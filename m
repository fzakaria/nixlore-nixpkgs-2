From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake-language-server: fix test error on macOS
Date: Thu, 30 Jul 2020 09:43:55 +0000
Message-ID: <94213.rc462879306@nixpkgs.nixlore.dev>
In-Reply-To: <94213.patch.cccd2f0d2c48@nixpkgs.nixlore.dev>
References: <94213@nixpkgs.nixlore.dev> <94213.patch.cccd2f0d2c48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94213#discussion_r462879306
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cmake-language-server/default.nix b/pkgs/development/tools/cmake-language-server/default.nix
> @@ -15,6 +16,12 @@ buildPythonApplication rec {
>      sha256 = "0vz7bjxkk0phjhz3h9kj6yr7wnk3g7lqmkqraa0kw12mzcfck837";
>    };
>  
> +  # can be removed after v0.1.2
> +  patches = stdenv.lib.optional stdenv.isDarwin (fetchpatch {
> +    url = "https://github.com/regen100/cmake-language-server/pull/24.patch";

please use the specific commit
```suggestion
    url = "https://github.com/regen100/cmake-language-server/commit/0ec120f39127f25898ab110b43819e3e9becb8a3.patch";
```
