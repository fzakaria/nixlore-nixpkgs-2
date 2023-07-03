From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passage: use getopt from nix on darwin
Date: Mon, 03 Jul 2023 15:24:56 +0000
Message-ID: <241293.rc1251035197@nixpkgs.nixlore.dev>
In-Reply-To: <241293.patch.9d4559f8437f@nixpkgs.nixlore.dev>
References: <241293@nixpkgs.nixlore.dev> <241293.patch.9d4559f8437f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241293#discussion_r1251035197
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/passage/default.nix b/pkgs/tools/security/passage/default.nix
> @@ -22,6 +24,13 @@ stdenv.mkDerivation {
>      sha256 = "1val8wl9kzlxj4i1rrh2iiyf97w9akffvr0idvbkdb09hfzz4lz8";
>    };
>  
> +  patches = lib.optional stdenv.isDarwin [

```suggestion
  patches = [
```

Or, in the worst case, `lib.optionals stdenv.isDarwin [`, with an `s` after `optional`.
