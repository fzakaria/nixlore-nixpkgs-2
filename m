From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zchunk: 1.1.6-> 1.1.8 & Add darwin support
Date: Wed, 23 Dec 2020 06:06:42 +0000
Message-ID: <107443.rc547689486@nixpkgs.nixlore.dev>
In-Reply-To: <107443.patch.a847120875f3@nixpkgs.nixlore.dev>
References: <107443@nixpkgs.nixlore.dev> <107443.patch.a847120875f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107443#discussion_r547689486
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zchunk/default.nix b/pkgs/development/libraries/zchunk/default.nix
> @@ -29,13 +30,16 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      zstd
>      curl
> +    argp-standalone # macOS lacks argp

If this is just needed for darwin, you can probably do something like

```
] ++ stdenv.lib.optional stdenv.isDarwin argp-standalone;
```
