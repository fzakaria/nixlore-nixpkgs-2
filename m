From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzflag: install desktop file and icon; enable parallel building
Date: Mon, 17 May 2021 00:29:18 +0000
Message-ID: <112719.rc633162490@nixpkgs.nixlore.dev>
In-Reply-To: <112719.rc607412366@nixpkgs.nixlore.dev>
References: <112719@nixpkgs.nixlore.dev> <112719.rc607412366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112719#discussion_r633162490
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/bzflag/default.nix b/pkgs/games/bzflag/default.nix
> @@ -11,10 +11,20 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-nmRlMwK2V72LX5b+EVCp/4Ch1Tptfoo1E4xrGwIAak0=";
>    };
>  
> +  patches = [ ./bzflag-2.4.20-desktop-file.patch ];

I'm a bit leery of using substitute given that it fails silently.  If a patch will make things too noisy, can we use sed?
