From: "MGlolenstine" <MGlolenstine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fermyon-spin: init at 1.2.1
Date: Thu, 18 May 2023 16:21:33 +0000
Message-ID: <230900.rc1198024884@nixpkgs.nixlore.dev>
In-Reply-To: <230900.rc1188843818@nixpkgs.nixlore.dev>
References: <230900@nixpkgs.nixlore.dev> <230900.rc1188843818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230900#discussion_r1198024884
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fermyon_spin/default.nix b/pkgs/development/tools/fermyon_spin/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, stdenv
> +, fetchzip
> +, autoPatchelfHook
> +, zlib
> +, gcc-unwrapped
> +}:
> +
> +stdenv.mkDerivation rec {

This is the exact error
```
building '/nix/store/87s3j1s886xm34mb0gm3anavw83r4fc0-source.drv'...

trying https://github.com/fermyon/spin/archive/v1.1.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 5565k    0 5565k    0     0   881k      0 --:--:--  0:00:06 --:--:--  947k
unpacking source archive /build/v1.1.0.tar.gz
error: No hash was found while vendoring the git dependency wit-bindgen-gen-core-0.2.0. You can add
       a hash through the `outputHashes` argument of `importCargoLock`:

       outputHashes = {
         "wit-bindgen-gen-core-0.2.0" = "<hash>";
       };

       If you use `buildRustPackage`, you can add this attribute to the `cargoLock`
       attribute set.
(use '--show-trace' to show detailed location information)
```
