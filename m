From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: fix crossSystem localSystem comparison
Date: Tue, 13 Jun 2023 08:26:09 +0000
Message-ID: <237427.rc1227735946@nixpkgs.nixlore.dev>
In-Reply-To: <237427.rc1227716576@nixpkgs.nixlore.dev>
References: <237427@nixpkgs.nixlore.dev> <237427.rc1227716576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237427#discussion_r1227735946
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/default.nix b/pkgs/stdenv/default.nix
> @@ -34,9 +34,11 @@ let
>  
>    stagesCustom = import ./custom args;
>  
> +  removeFunctions = a: lib.filterAttrs (_: v: !builtins.isFunction v) a;

Added your solution with the test I previously wrote (almost unchanged)
- #237512
