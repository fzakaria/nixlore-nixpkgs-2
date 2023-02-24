From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.4.5.62; carla: 2.5.1 -> 2.5.3
Date: Fri, 24 Feb 2023 21:10:58 +0000
Message-ID: <217424.rc1117653737@nixpkgs.nixlore.dev>
In-Reply-To: <217424.patch.c068047330d4@nixpkgs.nixlore.dev>
References: <217424@nixpkgs.nixlore.dev> <217424.patch.c068047330d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217424#discussion_r1117653737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
> @@ -1,91 +1,13 @@
> [...]
> -    '';
> -    license = licenses.gpl2Plus;
> -    maintainers = [ maintainers.minijackson ];
> -    platforms = platforms.linux;
> +  carla-unstable = libsForQt5.callPackage ./common.nix {
> +    version = "unstable-2023-02-12";
> +    hash = "sha256-OegwW8sfUV4IjBFrq38tpKbOMzZT0cvhL/u3Gr1m938=";
> +    rev = "4c29367b6e6f82e75746b9ee3a01f9d205c0beae";

Do we only need this for one package? Then we should not expose it on top-level and rather just do the overwrite for the one package
