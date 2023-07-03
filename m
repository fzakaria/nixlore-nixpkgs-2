From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passage: use getopt from nix on darwin
Date: Mon, 03 Jul 2023 17:25:54 +0000
Message-ID: <241293.rc1251140437@nixpkgs.nixlore.dev>
In-Reply-To: <241293.rc1251035197@nixpkgs.nixlore.dev>
References: <241293@nixpkgs.nixlore.dev> <241293.rc1251035197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241293#discussion_r1251140437
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/passage/default.nix b/pkgs/tools/security/passage/default.nix
> @@ -22,6 +24,13 @@ stdenv.mkDerivation {
>      sha256 = "1val8wl9kzlxj4i1rrh2iiyf97w9akffvr0idvbkdb09hfzz4lz8";
>    };
>  
> +  patches = lib.optional stdenv.isDarwin [

Okay, my reasoning here was that it doesn't need to break Linux builds if the patch would fail after an update, but this is fine as well :)
