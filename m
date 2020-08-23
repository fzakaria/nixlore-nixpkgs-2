From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kicad: reenable scriptingSupport
Date: Sun, 23 Aug 2020 11:28:04 +0000
Message-ID: <94934.rc475207722@nixpkgs.nixlore.dev>
In-Reply-To: <94934.rc475201578@nixpkgs.nixlore.dev>
References: <94934@nixpkgs.nixlore.dev> <94934.rc475201578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94934#discussion_r475207722
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/libraries.nix b/pkgs/applications/science/electronics/kicad/libraries.nix
> @@ -15,7 +15,8 @@ let
>    mkLib = name:
>      stdenv.mkDerivation {
>        pname = "kicad-${name}";
> -      version = "${version}";
> +      # don't duplicate a library because the day changed

clarified it a bit based on this suggestion, thanks
though i think these "libraries" should be made into fixed output derivations at some point, it's just a dataset, so changes to cmake etc shouldn't affect the output...
