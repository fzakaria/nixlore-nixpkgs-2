From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kicad: reenable scriptingSupport
Date: Sun, 23 Aug 2020 10:24:02 +0000
Message-ID: <94934.rc475201578@nixpkgs.nixlore.dev>
In-Reply-To: <94934.patch.43a6b7b88621@nixpkgs.nixlore.dev>
References: <94934@nixpkgs.nixlore.dev> <94934.patch.43a6b7b88621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94934#discussion_r475201578
X-GitHub-Login: gebner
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

```suggestion
      # Use the revision instead of `version` (which is the YYYY-MM-DD date)
      # to prevent useless recompilation when no changes are made to the library
```
