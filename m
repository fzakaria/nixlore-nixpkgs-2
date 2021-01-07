From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zynaddsubfx: use zyn-fusion as default gui module
Date: Thu, 07 Jan 2021 19:59:36 +0000
Message-ID: <91674.rc553556905@nixpkgs.nixlore.dev>
In-Reply-To: <91674.rc553337095@nixpkgs.nixlore.dev>
References: <91674@nixpkgs.nixlore.dev> <91674.rc553337095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91674#discussion_r553556905
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zynaddsubfx/default.nix b/pkgs/applications/audio/zynaddsubfx/default.nix
> @@ -1,30 +1,118 @@
> [...]
>  
> -stdenv.mkDerivation  rec {
> +assert alsaSupport -> alsaLib != null;
> +assert dssiSupport -> dssi != null && ladspaH != null;
> +assert jackSupport -> libjack2 != null;
> +assert lashSupport -> lash != null;
> +assert portaudioSupport -> portaudio != null;
> +

Ok, yeah I think the only case where this makes a difference is if one of the packages didn't exist, and it's feature wasn't enabled by default, but it would probably be better to get an error if it didn't. Thanks, I will submit another update.
