From: "vroad" <vroad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jre_minimal package does not strip libjvm.so by default to make package size smaller
Date: Tue, 09 Mar 2021 08:39:36 +0000
Message-ID: <115486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115486
X-GitHub-Login: vroad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
jre_minimal package does not strip jlink result file. It should strip `libjvm.so` by default to save disk space.
If I run `strip -p --strip-unneeded ./lib/server/libjvm.so`, the size goes down to 17.5MB from 232.6MB.

**To Reproduce**
Steps to reproduce the behavior:

Create some derivation that uses jre_minimal. jre_minimal will create libjvm.so using jlink, though it doesn't strip the binary at all.
```nix
{ jre, stdenv }:
stdenv.mkDerivation {
  # other configs...
  installPhase = ''
    # other scripts...
    wrapProgram "$out/bin/my-app" \
      --set JAVA_HOME "${jre.home}"
  '';
}
```
```nix
let
  sources = import ./sources.nix;
  pkgs = import sources.nixpkgs { };
  jre = pkgs.jre_minimal.override {
    modules = [
      "java.base"
    ];
    jdk = pkgs.jdk11_headless;
  };
  myApp = pkgs.callPackage ./my-app.nix {
    inherit jre;
  };
in
myApp
```
**Expected behavior**
jre_minimal strip the binary by default to make `libjvm.so` smaller.

**Additional context**
Related GitHub issue: https://github.com/docker-library/openjdk/issues/217
Related NixOS discourse discussion: https://discourse.nixos.org/t/how-to-create-a-docker-image-with-minimal-jdk-11-there-is-no-jre11-headless/11849/8

I don't know how strip works. What's the difference between `--strip-unneeded` and `--strip-debug`? Which one is better in this case?

**Notify maintainers**

@raboof
@roberth

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.121-linuxkit, Alpine Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixpkgs-21.05pre273941.a2b0ea6865b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115486
