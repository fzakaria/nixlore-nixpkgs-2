From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add `stdenv.isAvailable pkg`
Date: Tue, 01 Aug 2023 18:16:16 +0000
Message-ID: <245322.rc1280989167@nixpkgs.nixlore.dev>
In-Reply-To: <245322.rc1280906459@nixpkgs.nixlore.dev>
References: <245322@nixpkgs.nixlore.dev> <245322.rc1280906459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322#discussion_r1280989167
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -232,6 +232,8 @@ else let
>  
>    outputs = outputs';
>  
> +  referencesOnBuild = nativeBuildInputs ++ propagatedNativeBuildInputs;
> +  referencesOnHost = buildInputs ++ propagatedBuildInputs;
>    references = nativeBuildInputs ++ buildInputs

> This pr has big performance impacts too (current ofborg eval time is ~11 minutes)

Percentages are more useful here: ~5% on all but one metric (and that one metric at +10% is **not** an allocation metric).

That said, there are still lots of optimization opportunities.  If performance is the only remaining obstacle I will implement those.  I believe the overhead can be brought down to ~1% but I don't want to put in that effort if it's going to be wasted.
