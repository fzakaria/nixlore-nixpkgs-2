From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scry: does not build with latest crystal
Date: Mon, 01 Feb 2021 08:26:32 +0000
Message-ID: <111524.rc567636721@nixpkgs.nixlore.dev>
In-Reply-To: <111524.rc567620983@nixpkgs.nixlore.dev>
References: <111524@nixpkgs.nixlore.dev> <111524.rc567620983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111524#discussion_r567636721
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9569,7 +9569,7 @@ in
>  
>    icr = callPackage ../development/tools/icr { };
>  
> -  scry = callPackage ../development/tools/scry {};
> +  scry = callPackage ../development/tools/scry { crystal = crystal_0_35; };

Do you have a reference to where we've decided to use that approach as opposed to just overriding the input? IMHO is less messy to do it this way although it is of course less clear for someone who is just looking at the derivation itself in isolation to figure out what is going on.
