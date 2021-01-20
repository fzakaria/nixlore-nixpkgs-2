From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: update xcode versions
Date: Wed, 20 Jan 2021 16:40:27 +0000
Message-ID: <100687.rc561112762@nixpkgs.nixlore.dev>
In-Reply-To: <100687.patch.a128336cf6d0@nixpkgs.nixlore.dev>
References: <100687@nixpkgs.nixlore.dev> <100687.patch.a128336cf6d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100687#discussion_r561112762
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/xcode/default.nix b/pkgs/os-specific/darwin/xcode/default.nix
> @@ -1,10 +1,10 @@
> [...]
> +{ requireFile, targetPlatform, lib }:
>  
>  let requireXcode = version: sha256:
>    let
>      xip = "Xcode_" + version +  ".xip";
>      # TODO(alexfmpe): Find out how to validate the .xip signature in Linux
> -    unxip = if stdenv.isDarwin
> +    unxip = if targetPlatform.isDarwin

this should be stdenv or buildPlatform ~ users will use these instructions on the machine their building things, not what they're targeting
