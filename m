From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PAM authentication for nginx not working on NixOS
Date: Mon, 06 Jan 2025 23:29:43 +0000
Message-ID: <117578.c2574105233@nixpkgs.nixlore.dev>
In-Reply-To: <117578@nixpkgs.nixlore.dev>
References: <117578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117578#issuecomment-2574105233
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR: Patching PAM seems like a bad idea, I went with another route. Try it out, if you like.

---

After some further investigation I now understand that the `HELPER_COMPILE` directive I mentioned above isn't meant as a build customization option; it looks like this is an internal directive that is used to differentiate the builds for `pam_unix.so` and the helper binaries (such as `unix_chkpwd`) at compile time -- they seem to share a large portion of their codebase otherwise.

This means that simply overriding some compiler flag during the build doesn't really work. I succeeded in patching `linux-pam` such that `pam_unix.so` would perform the checks itself (instead of running a helper), but in the end, that only means that `nginx` still runs in the `shadow` group, which I'm also not too much of a fan of.

After further thought and tests, I've now found a solution I'm considering good enough for my use case (which is not a very critical one: a personal home server not exposed to the internet). _Note_ that I'm neither an expert in security nor in how PAM operates (or its administration), so take this with a grain of salt. And: If someone here knows a better solution for these issues, I'm thankful for any pointers :)

---

The solution I arrived at was this: I wrote another [simple PAM helper binary](https://github.com/mfrischknecht/pam_proxy_helper/tree/master) that performs auth and account validity checks when called through `pam_exec.so`. This means I can have `nginx` issue its own PAM checks against a "proxy" policy which simply causes my helper to be called. For this `pam_proxy_helper`, I register a NixOS security wrapper that is `setuid(root)` and `setgid(shadow)`, which means that `nginx` itself now doesn't need to acquire either of these privileges anymore.

The upside of this is that my `nginx` service now also requires far fewer additional privileges than @jluttine [outlined in 2021](https://github.com/NixOS/nixpkgs/issues/117578#issuecomment-808150962); essentially, `nginx` only still needs the rights to run the binary (which implies `setuid` and `setgid`); but, importantly, `CAP_SETUID` now only has to be in the _bounding set_ of capabilities, _not in the ambient set_. Meaning: `nginx` itself shouldn't be able to call `setuid()` from its own logic.
```nix
{ config, lib, pkgs, ... }:

{
  systemd.services.nginx.serviceConfig = {
    NoNewPrivileges = lib.mkForce false;
    CapabilityBoundingSet = [ "CAP_SETUID" ];
    SystemCallFilter = [ "setuid" "setgid" "capset" ];
  };

  security.wrappers.pam_proxy_helper =
    let bin = (pkgs.callPackage ./pam_proxy_helper.nix { });
    in {
      owner = "root";   setuid = true;
      group = "shadow"; setgid = true;
      source = "${bin}/bin/pam_proxy_helper";
    };

  services.nginx = {
    enable = true;
    additionalModules = [ pkgs.nginxModules.pam ];

    # ...

    virtualHosts."myapp.example.com" = {
      locations."/".proxyPass = "http://127.0.0.1:1234/";

      # ...

      extraConfig = ''
        auth_pam "Restricted";
        auth_pam_service_name "nginx_proxy";
      '';
    };
  };

  security.pam.services = {
    nginx_proxy = {
      setEnvironment = false;
      text = ''
        auth required pam_exec.so expose_authtok ${config.security.wrapperDir}/pam_proxy_helper nginx_target
        account required pam_permit.so
        session required pam_permit.so
      '';
    };

    nginx_target = {
      setEnvironment = false;
      text = ''
        auth required pam_unix.so
        account required pam_unix.so
        session required pam_permit.so
      '';
    };
  };
}
```
For the helper binary, I use this `pam_proxy_helper.nix`:
```nix
{ lib
, rustPlatform
, fetchFromGitHub
, llvmPackages
, stdenv
, pam
}:

with import <nixpkgs> {};

rustPlatform.buildRustPackage rec {
  pname = "pam_proxy_helper";
  version = "0.1.0";

  src = fetchFromGitHub {
    owner = "mfrischknecht";
    repo = "pam_proxy_helper";
    rev = "versions/${version}";
    hash = "sha256-yRFsxUx0TUYYJo1HQlcJ7VI5YLmkduyY0SLQgDXUQ7I=";
  };

  cargoHash = "sha256-yYeL0iYdT007BYme4Nrao7A+W6SZB2/C2iN4hfvGzeE=";

  buildInputs = [ stdenv.cc.libc pam ];
  nativeBuildInputs = [ rustPlatform.bindgenHook ];
  LIBCLANG_PATH="${llvmPackages.libclang.lib}/lib";

  meta = {
    license = lib.licenses.agpl3Only;
    homepage = "https://github.com/mfrischknecht/pam_proxy_helper";
    description = "A proxy helper to run PAM auth requests through `pam_exec`";
  };
}
```
