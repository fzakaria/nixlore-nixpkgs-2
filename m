From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxslt: use python3 on darwin
Date: Sat, 30 Jan 2021 01:48:43 +0000
Message-ID: <111212.rc567178102@nixpkgs.nixlore.dev>
In-Reply-To: <111212.rc567133438@nixpkgs.nixlore.dev>
References: <111212@nixpkgs.nixlore.dev> <111212.rc567133438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111212#discussion_r567178102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15555,7 +15555,7 @@ in
>    libxmp = callPackage ../development/libraries/libxmp { };
>  
>    libxslt = callPackage ../development/libraries/libxslt {
> -    python = if stdenv.isDarwin then python2 else python3;
> +    python = python3;

For this PR only this package should be changed. If you feel motivated to change the other packages you can do a treewide PR and if it has zero rebuilds we can merge. If it rebuilds things it should be done package by package or in smaller batches of maybe 5 to make it reviewable. 

I don't have a problem with breaking python 2 combability. We removed packages using python 2 pr upgraded them to python 3 and it is no longer build by default which means most packages are not tested on python 2 anymore.

I think you can probably rip out most of the python 2 stuff from libxml if some package in the master does not require it.

Also breaking overlays is usually not considered at all because if so we couldn't have done the python 2 removal.
