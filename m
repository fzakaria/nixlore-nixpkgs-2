From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] git-mediate: 1.0.8 -> 1.0.8.1
Date: Mon, 02 Nov 2020 02:01:07 +0000
Message-ID: <102353.rc515707542@nixpkgs.nixlore.dev>
In-Reply-To: <102353.patch.e5aef9821bf5@nixpkgs.nixlore.dev>
References: <102353@nixpkgs.nixlore.dev> <102353.patch.e5aef9821bf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102353#discussion_r515707542
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -102193,7 +102193,7 @@ self: {
>         description = "Tool to help resolving git conflicts";
>         license = stdenv.lib.licenses.gpl2;
>         hydraPlatforms = stdenv.lib.platforms.none;

@KaiHa @bhipple You also have to remove this `hydraPlatforms = ` line.  If you don't, then Hydra will not build this package.  You'll always have to build it locally.

Please send a follow-up PR removing this line.
