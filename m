From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/trivial: Optimize pipe, showWarnings and toHexString
Date: Sun, 29 Aug 2021 21:30:47 +0000
Message-ID: <135840.rc698073624@nixpkgs.nixlore.dev>
In-Reply-To: <135840.patch.d8b41b91cbe6@nixpkgs.nixlore.dev>
References: <135840@nixpkgs.nixlore.dev> <135840.patch.d8b41b91cbe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135840#discussion_r698073624
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -308,7 +306,7 @@ rec {
>  
>    info = msg: builtins.trace "INFO: ${msg}";
>  
> -  showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
> +  showWarnings = warnings: res: builtins.foldl' warn res warnings;

This breaks.
