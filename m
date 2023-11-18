From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix for Feh's right-click buffer overflow crash
Date: Sat, 18 Nov 2023 23:41:34 +0000
Message-ID: <259649.rc1398289370@nixpkgs.nixlore.dev>
In-Reply-To: <259649.patch.d81ca2b405b1@nixpkgs.nixlore.dev>
References: <259649@nixpkgs.nixlore.dev> <259649.patch.d81ca2b405b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259649#discussion_r1398289370
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/feh/default.nix b/pkgs/applications/graphics/feh/default.nix
> @@ -14,6 +14,11 @@ stdenv.mkDerivation rec {
>      hash = "sha256-9NJ6zgQHcFJPmRlqJuCMXcKjLvDPUG+QvKGTJlWvWK4=";
>    };
>  
> +  patches = [
> +    # upstream PR: https://github.com/derf/feh/pull/723
> +    ./0001-Right-click-crash-fix.patch

Please use `fetchpath` instead (on https://github.com/derf/feh/commit/2c31f8863b80030e772a529ade519fc2fee4a991.patch)
