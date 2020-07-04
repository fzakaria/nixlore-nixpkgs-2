From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-music-scripts: fix build
Date: Sat, 04 Jul 2020 17:35:40 +0000
Message-ID: <92275.rc449791274@nixpkgs.nixlore.dev>
In-Reply-To: <92275.patch.2e050546b86b@nixpkgs.nixlore.dev>
References: <92275@nixpkgs.nixlore.dev> <92275.patch.2e050546b86b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92275#discussion_r449791274
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/google-music-scripts/default.nix b/pkgs/tools/audio/google-music-scripts/default.nix
> @@ -1,19 +1,36 @@
>  { lib, python3 }:
>  
> -with python3.pkgs;
> +let
> +  py = python3.override {

It would be nice if everywhere we did this, we used a composable form, like the one in https://github.com/NixOS/nixpkgs/issues/44426

As it stands, this wipes out any other overlays you have, so if you have something like an SSL cert fix for python `certifi`, your google-music-scripts pkg won't have it.
