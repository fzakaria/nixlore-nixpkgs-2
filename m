From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimpager: supply runtimeShell to Makefile
Date: Wed, 22 Sep 2021 19:46:37 +0000
Message-ID: <138985.rc714258250@nixpkgs.nixlore.dev>
In-Reply-To: <138985.patch.fda25f88d238@nixpkgs.nixlore.dev>
References: <138985@nixpkgs.nixlore.dev> <138985.patch.fda25f88d238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138985#discussion_r714258250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vimpager/build.nix b/pkgs/tools/misc/vimpager/build.nix
> @@ -18,6 +19,10 @@ stdenv.mkDerivation {
>      rev    = version;
>    };
>  
> +  postPatch = lib.optionalString (version != "2.06") ''

So 2.07 and 2.05 don't need this? Why do we need this condition at all?
