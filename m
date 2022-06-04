From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailcap hash change infinite recursion
Date: Sat, 04 Jun 2022 20:23:50 +0000
Message-ID: <176286.c1146680288@nixpkgs.nixlore.dev>
In-Reply-To: <176286@nixpkgs.nixlore.dev>
References: <176286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176286#issuecomment-1146680288
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this has exposed a larger problem which is infinite recursions

repro by emptying mailcap hash

```nix
error: infinite recursion encountered

       at //builtin/derivation.nix:19:19:
       … while evaluating 'optionalString'

       at /nix/store/1ljgyxz46vh768ya2djkmf3cqsn3ln1p-source/lib/strings.nix:203:5:

          202|     # String to return if condition is true
          203|     string: if cond then string else "";
             |     ^
          204|

       … from call site

       at /nix/store/1ljgyxz46vh768ya2djkmf3cqsn3ln1p-source/pkgs/development/interpreters/python/cpython/default.nix:278:8:

          277|       --replace "'/bin/sh'" "'${bash}/bin/sh'"
          278|   '' + optionalString mimetypesSupport ''
             |        ^
          279|     substituteInPlace Lib/mimetypes.py \

       … while evaluating the attribute 'postPatch' of the derivation 'python3-3.9.13'

       at /nix/store/1ljgyxz46vh768ya2djkmf3cqsn3ln1p-source/pkgs/stdenv/generic/make-derivation.nix:278:7:

          277|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          278|       name =
             |       ^
          279|         let

       … while evaluating the attribute 'nativeBuildInputs' of the derivation 'python3.9-buildcatrust-0.1.3'

       at /nix/store/1ljgyxz46vh768ya2djkmf3cqsn3ln1p-source/pkgs/stdenv/generic/make-derivation.nix:278:7:

          277|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          278|       name =
             |       ^
          279|         let

       … while evaluating the attribute 'nativeBuildInputs' of the derivation 'nss-cacert-3.77'

       at /nix/store/1ljgyxz46vh768ya2djkmf3cqsn3ln1p-source/pkgs/stdenv/generic/make-derivation.nix:278:7:

          277|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          278|       name =
             |       ^
          279|         let

       … while evaluating the attribute 'SSL_CERT_FILE' of the derivation 'mailcap-2.1.53'

       at /nix/store/1ljgyxz46vh768ya2djkmf3cqsn3ln1p-source/pkgs/stdenv/generic/make-derivation.nix:278:7:

          277|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          278|       name =
             |       ^
          279|         let
```
