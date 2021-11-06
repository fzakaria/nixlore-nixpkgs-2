From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocamlPackages.ocaml: build fails on aarch64-apple-darwin
Date: Sat, 06 Nov 2021 00:05:29 +0000
Message-ID: <144785.c962286743@nixpkgs.nixlore.dev>
In-Reply-To: <144785@nixpkgs.nixlore.dev>
References: <144785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144785#issuecomment-962286743
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails in master branch while configuring like this:

```
configure flags: --disable-static -prefix /nix/store/0w9n5af4m1nwps6qjxigxf6jc7h9bqww-ocaml-4.12.0 --host=aarch64-apple-darwin --target=aarch64-apple-darwin
configure: Configuring OCaml version 4.12.0
checking build system type... aarch64-apple-darwin21.1.0
checking host system type... aarch64-apple-darwin
checking target system type... aarch64-apple-darwin
```

With the following change it compiles:

```diff
diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
index e4cec4cf52e..ae6acfe0195 100644
--- a/pkgs/development/compilers/ocaml/generic.nix
+++ b/pkgs/development/compilers/ocaml/generic.nix
@@ -64,7 +64,6 @@ stdenv.mkDerivation (args // {
     "-target ${stdenv.targetPlatform.config}"
   ];
   dontAddStaticConfigureFlags = lib.versionOlder version "4.08";
-  configurePlatforms = lib.optionals (lib.versionAtLeast version "4.08") [ "host" "target" ];
   # x86_64-unknown-linux-musl-ld: -r and -pie may not be used together
   hardeningDisable = lib.optional (lib.versionAtLeast version "4.09" && stdenv.hostPlatform.isMusl) "pie";
 

```

```
configure flags: --disable-static -prefix /nix/store/s2m7f8vxa0i9d0vyr225y70chb4clr0p-ocaml-4.12.0
configure: Configuring OCaml version 4.12.0
checking build system type... aarch64-apple-darwin21.1.0
checking host system type... aarch64-apple-darwin21.1.0
checking target system type... aarch64-apple-darwin21.1.0
```

Hopefully this gives somebody a clue on how to fix this properly.
