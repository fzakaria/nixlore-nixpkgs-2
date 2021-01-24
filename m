From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Sun, 24 Jan 2021 04:45:23 +0000
Message-ID: <100066.rc563236901@nixpkgs.nixlore.dev>
In-Reply-To: <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r563236901
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/libraries.nix b/pkgs/applications/science/electronics/kicad/libraries.nix
> @@ -1,39 +1,25 @@
> [...]
> -with lib;
>  let
>    mkLib = name:
>      stdenv.mkDerivation {
>        pname = "kicad-${name}";
> -      # Use the revision instead of `version` (which is an ISO 8601 date)
> -      # to prevent duplicating the library when just the date changed
> -      version = "${builtins.substring 0 10 libSources.${name}.rev}";

this was a rev substring for a very good reason
with it being the date (for kicad-unstable), the 3D models get downloaded and "built" again when only the date, but nothing else, changed
since this is a ~6gb download, i strongly believe it is worth avoiding if at all possible (which it is)

(i suspect this PR causes this to now be the date, but i can't actually tell...)
