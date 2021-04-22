From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [staging] boost: bump default version to 1.7x
Date: Thu, 22 Apr 2021 19:53:45 +0000
Message-ID: <120259.rc618696319@nixpkgs.nixlore.dev>
In-Reply-To: <120259@nixpkgs.nixlore.dev>
References: <120259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120259#discussion_r618696319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/1.75.nix b/pkgs/development/libraries/boost/1.75.nix
> @@ -1,12 +1,19 @@
>  { callPackage, fetchurl, fetchpatch, ... } @ args:
>  
> +let
> +  major = "1";
> +  minor = "75";
> +  patch = "0";
> +  version-dots = "${major}.${minor}.${patch}";
> +  version-official = "${major}_${minor}_${patch}";

Why are you not using ``replaceStrings ["."] ["_"]`` on the version number?
