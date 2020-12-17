From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoModule buildFlagsArray passed as a single argument
Date: Thu, 17 Dec 2020 23:56:52 +0000
Message-ID: <107124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107124
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

buildFlagsArray can only usefully accept a single flag for `go build`

**To Reproduce**
Steps to reproduce the behavior:

This expresion:
```
    knative-client = { stdenv, buildGoModule, fetchFromGitHub}:
    buildGoModule rec {
      pname = "knative-client";
      version = "0.17.4";

      src = fetchFromGitHub {
        owner  = "knative";
        repo   = "client";
        rev    = "v${version}";

        sha256 = "1qws67b7araacrfkka5x4js3s16j0x992cd521w5swbdss964hhc";
      };

      buildFlagsArray = ["-mod=vendor" "-o=kn"];

      #vendorSha256 = "000g5pih2rz974dcianlb05fpgrj3y7h32awf3cp41gh448gxd24";
      vendorSha256 = null;
      subPackages = [ "istioctl/cmd/..." ];
    };
```

when built produces

```
these derivations will be built:
  /nix/store/f24q4dl55cxqr9mk2g8376p5q9l9dwmh-knative-client-0.17.4.drv
building '/nix/store/f24q4dl55cxqr9mk2g8376p5q9l9dwmh-knative-client-0.17.4.drv'...
unpacking sources
unpacking source archive /nix/store/h5jap3d3vl8jyl3i0m17ka83nhmapgpf-source
source root is source
patching sources
configuring
building
Building subPackage ./cmd/kn
-mod=vendor -o=kn not supported (can be '', 'mod', 'readonly', or 'vendor')
builder for '/nix/store/f24q4dl55cxqr9mk2g8376p5q9l9dwmh-knative-client-0.17.4.drv' failed with exit code 1
error: build of '/nix/store/f24q4dl55cxqr9mk2g8376p5q9l9dwmh-knative-client-0.17.4.drv' failed
```

because the build phase is essentially

`go build "-mod=vendor -o=kn"` which is parse by the Go flags package as `mod: "vendor -o=kn"`

**Expected behavior**

An attribute passed to goBuildModule (or Package for that matter - the code there looks very similar, but I haven't confirmed this behavior) called "buildFlagsArray" would be passed to `go build` as individual arguments.

**Additional context**
I note that I run into this pretty frequently when I need to build a new Go program from scratch in a shell.nix - I infer that others have encountered this problem as a blocker when trying to add things to nixpkgs. I'm unsure why it hasn't been reported as an issue before now.

**Notify maintainers**
@zowoq @maralorn @adisbladis 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.75, NixOS, 20.03.3231.0bf298df24f (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"home-manager-20.03, nixos-20.03.3231.0bf298df24f, nixpkgs-20.03.3231.0bf298df24f"`
 - channels(judson): `"home-manager-20.03, nixpkgs-20.03.3231.0bf298df24f"`
 - nixpkgs: `/home/judson/.nix-defexpr/channels/nixpkgs`

(git logs of this file don't indicate significant changes since 20.03, though)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107124
