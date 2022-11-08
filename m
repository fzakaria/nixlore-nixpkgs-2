From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aseprite-unfree: 1.2.16.3 -> 1.2.40 and drop the free version
Date: Tue, 08 Nov 2022 18:24:34 +0000
Message-ID: <200202.rc1016979347@nixpkgs.nixlore.dev>
In-Reply-To: <200202.patch.7c2a459244b0@nixpkgs.nixlore.dev>
References: <200202@nixpkgs.nixlore.dev> <200202.patch.7c2a459244b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200202#discussion_r1016979347
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27294,7 +27294,7 @@ with pkgs;
>    asap = callPackage ../tools/audio/asap { };
>  
>    aseprite = callPackage ../applications/editors/aseprite { };
> -  aseprite-unfree = aseprite.override { unfree = true; };
> +  aseprite-unfree = aseprite; # backwards compatibility

Disclaimer: I'm not a maintainer or a long-time contributor yet either. This is just my opinion.

~If we drop `aseprite-unfree`, I think it would be better to add a throw in `pkgs/top-level/aliases.nix` that explains users should either switch to `aseprite` or `libresprite`.~

Please scratch this. I got my "free" and "unfree" backwards!
