From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_1: 1.1.1l -> 1.1.1m
Date: Sat, 15 Jan 2022 06:50:23 +0000
Message-ID: <150733.rc785279118@nixpkgs.nixlore.dev>
In-Reply-To: <150733.rc771831929@nixpkgs.nixlore.dev>
References: <150733@nixpkgs.nixlore.dev> <150733.rc771831929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150733#discussion_r785279118
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -192,15 +192,15 @@ in {
> [...]
>      patches = [
>        ./1.1/nix-ssl-cert-file.patch
> 
>        (if stdenv.hostPlatform.isDarwin
>         then ./use-etc-ssl-certs-darwin.patch
>         else ./use-etc-ssl-certs.patch)
> -    ] ++ lib.optionals (stdenv.isDarwin) [
> +    ] ++ lib.optionals (stdenv.isDarwin && (builtins.substring 5 5 version) < "m") [

This doesn't take effect without `rec` after `common`.

```
applying patch /nix/store/zj80b7imvm8s8dsnnnnyyyxmm7bfk0z4-macos-yosemite-compat.patch
patching file crypto/rand/rand_unix.c
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
```

Just out of curiosity, what does the `version` here without `rec` refer to?
