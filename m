From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discocss: make discord target binary configurable
Date: Sun, 30 Oct 2022 22:06:56 +0000
Message-ID: <197788.rc1008934009@nixpkgs.nixlore.dev>
In-Reply-To: <197788.patch.e5338d66c5dd@nixpkgs.nixlore.dev>
References: <197788@nixpkgs.nixlore.dev> <197788.patch.e5338d66c5dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197788#discussion_r1008934009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/discocss/default.nix b/pkgs/tools/misc/discocss/default.nix
> @@ -17,6 +18,15 @@ stdenvNoCC.mkDerivation rec {
>      sha256 = "sha256-afmQCOOZ1MwQkbZZNHYfq2+IRv2eOtYBrGVHzDEbUHw=";
>    };
>  
> +  patches = lib.optional discordAlias [

If discordAlias is false then this is a noop, right? then we shouldn't apply the patch conditionally.
