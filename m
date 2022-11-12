From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upower: fix on i686 by removing one test check
Date: Sat, 12 Nov 2022 21:40:13 +0000
Message-ID: <200670.rc1020809390@nixpkgs.nixlore.dev>
In-Reply-To: <200670.patch.6667ea80caf9@nixpkgs.nixlore.dev>
References: <200670@nixpkgs.nixlore.dev> <200670.patch.6667ea80caf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200670#discussion_r1020809390
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/upower/default.nix b/pkgs/os-specific/linux/upower/default.nix
> @@ -40,6 +40,11 @@ stdenv.mkDerivation rec {
>      hash = "sha256-+C/4dDg6WTLpBgkpNyxjthSdqYdaTLC8vG6jG1LNJ7w=";
>    };
>  
> +  # Remove when this is fixed upstream:
> +  # https://gitlab.freedesktop.org/upower/upower/-/issues/214
> +  patches = lib.optional (stdenv.hostPlatform.system == "i686-linux")
> +    ./i686-test-remove-battery-check.patch;

FYI: if we apply the patch conditional it will probably be forgotten to be rebased in the future and might not apply eventually.
