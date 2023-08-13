From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottles: fix GStreamer on 32 bit apps
Date: Sun, 13 Aug 2023 10:36:39 +0000
Message-ID: <248898.rc1292749377@nixpkgs.nixlore.dev>
In-Reply-To: <248898.patch.dd2277f8b23b@nixpkgs.nixlore.dev>
References: <248898@nixpkgs.nixlore.dev> <248898.patch.dd2277f8b23b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248898#discussion_r1292749377
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/fhsenv.nix b/pkgs/applications/misc/bottles/fhsenv.nix
> @@ -92,10 +91,6 @@ let fhsEnv = {
>        zlib # Freetype
>      ] ++ xorgDeps pkgs
>      ++ extraLibraries pkgs;
> -
> -  profile = ''
> -    export GST_PLUGIN_PATH=/usr/lib32/gstreamer-1.0:/usr/lib64/gstreamer-1.0
> -  '';

I removed this environment variable because it seems to not be needed anymore.
Needs more testing on 64 bit applications.
