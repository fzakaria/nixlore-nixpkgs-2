From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add `stdenv.isAvailable pkg`
Date: Wed, 02 Aug 2023 20:18:24 +0000
Message-ID: <245322.rc1282377943@nixpkgs.nixlore.dev>
In-Reply-To: <245322.rc1280906459@nixpkgs.nixlore.dev>
References: <245322@nixpkgs.nixlore.dev> <245322.rc1280906459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322#discussion_r1282377943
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

Latest eval report, at 4141be0.  It's basically neutral; a mixed bag of under-5% changes (about half faster, half slower).  The only thing that stands out is the +12% on `nrLookups`, but attrset lookups are fast and allocate no memory -- this metric is far less important than most of the others.

![eval-report](https://github.com/NixOS/nixpkgs/assets/54836058/e38a5c67-631e-445d-aa7c-b98590206a9e)
