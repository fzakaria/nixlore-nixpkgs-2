From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: fix crossSystem localSystem comparison
Date: Tue, 13 Jun 2023 08:13:51 +0000
Message-ID: <237427.rc1227716576@nixpkgs.nixlore.dev>
In-Reply-To: <237427.patch.e5e5fd10b798@nixpkgs.nixlore.dev>
References: <237427@nixpkgs.nixlore.dev> <237427.patch.e5e5fd10b798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237427#discussion_r1227716576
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

I wrote a similar equality function here https://github.com/NixOS/nixpkgs/pull/231940/files#diff-2165823a8d82c5dd1353601bd290df8bd431f9ee2096750d9ef655cf5d251998

It's a bit more selective about the arguments it ignores, but that might make it unnecessarily fragile. I feel like your solution is probably better.

Though still fragile if someone puts a function in a nested attrset.
