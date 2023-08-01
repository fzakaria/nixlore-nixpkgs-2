From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add `stdenv.isAvailable pkg`
Date: Tue, 01 Aug 2023 16:49:27 +0000
Message-ID: <245322.rc1280906459@nixpkgs.nixlore.dev>
In-Reply-To: <245322.patch.9bf0eac7ba23@nixpkgs.nixlore.dev>
References: <245322@nixpkgs.nixlore.dev> <245322.patch.9bf0eac7ba23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322#discussion_r1280906459
X-GitHub-Login: Artturin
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

`references` was added in https://github.com/nixos/nixpkgs/commit/eaee2a119916b2761d08cb8f68f1b4afbde15e51

> This option makes `meta.evaluate` into a close approximation of the result of
evaluating `.outPath` by checking all the dependencies recursively at a cost of
2x slowdown. Note that actually evaluating `.outPath` costs some
5x-7x more because `.outPath` also computes all the hashes.

This pr has big performance impacts too (current ofborg eval time is ~11 minutes)
![image](https://github.com/NixOS/nixpkgs/assets/56650223/0c2ba7ee-6a5a-4aa4-895c-0493b150c301)
