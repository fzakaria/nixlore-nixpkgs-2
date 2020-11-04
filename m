From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixops: Darwin install broken
Date: Wed, 04 Nov 2020 10:11:40 +0000
Message-ID: <102740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102740
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to install nix-ops on macOS I get the following error
(I'm using nixpkgs-unstable)

```
Package ‘libtirpc-1.2.7-rc4’ in /nix/store/l4bjd5q4g84sv47dsrgi0ksmhs8rc0nn-nixpkgs-unstable-21.03pre249529.38bff9a5ed2/nixpkgs-unstable/pkgs/development/libraries/ti-rpc/default.nix:33 is not supported on ‘x86_64-darwin’, refusing to evaluate.
```

Looking at old issues there were a couple on build being broken on darwin. Is it supposed to work?

Using verbose, it seems to be an issue related to libvirt

```
trace: while evaluating the attribute 'buildInputs' of the derivation 'libvirt-5.9.0'
at: (192:11) in file: /nix/store/l4bjd5q4g84sv47dsrgi0ksmhs8rc0nn-nixpkgs-unstable-21.03pre249529.38bff9a5ed2/nixpkgs-unstable/pkgs/stdenv/generic/make-derivation.nix

   191|         // (lib.optionalAttrs (!(attrs ? name) && attrs ? pname && attrs ? version)) {
   192|           name = "${attrs.pname}-${attrs.version}";
      |           ^
   193|         } // (lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform && !dontAddHostSuffix && (attrs ? name || (attrs ? pname && attrs ? version)))) {

trace: while evaluating the attribute 'buildInputs' of the derivation 'python2.7-libvirt-5.9.0'
```

indeed looking at the package definition
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/package-management/nixops/generic.nix#L24
libvirt_5_9_0 is the package broken on darwin.

Perhaps it's impossible to upgrade libvirt in python2 ?

I'm not an expert on python, so not sure how to move forward with this one.

I'm open to testing ideas for a fix.

issue open in nixops as well https://github.com/NixOS/nixops/issues/1416

@AmineChikhaoui  @edolstra @domenkozar 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102740
