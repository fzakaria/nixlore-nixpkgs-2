From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: make sure that src/version actually refer to the declaring file
Date: Thu, 28 Oct 2021 21:25:23 +0000
Message-ID: <143234.rc738786303@nixpkgs.nixlore.dev>
In-Reply-To: <143234.patch.63185299f4c8@nixpkgs.nixlore.dev>
References: <143234@nixpkgs.nixlore.dev> <143234.patch.63185299f4c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143234#discussion_r738786303
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -70,6 +70,18 @@
>  assert stdenv.isLinux;
>  
>  let
> +  # Dirty hack to make sure that `version` & `src` have

I think you can set it more directly, like https://github.com/NixOS/nixpkgs/blob/2547026a340d2eca37884dea95d3260b6d8212cb/pkgs/development/haskell-modules/generic-builder.nix#L302

If that works (it should), you can get rid of the hack.
