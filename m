From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mir: init at 2.11.0
Date: Wed, 28 Dec 2022 14:24:42 +0000
Message-ID: <207534.rc1058383185@nixpkgs.nixlore.dev>
In-Reply-To: <207534.patch.51f8a13f81f7@nixpkgs.nixlore.dev>
References: <207534@nixpkgs.nixlore.dev> <207534.patch.51f8a13f81f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207534#discussion_r1058383185
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +, eglexternalplatform
> +, doxygen
> +, libxslt
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "mir";
> +  version = "2.10.0";

IIRC QtMir used to be stuck on Mir 1.x back when I attempted this because 2.x removed some APIs that were required by the integration. Do you know if this been resolved since then? If you run into problems later down the line with QtMir / Lomiri, you may also have to additionally / instead package [Mir 1.8.2](https://github.com/MirServer/mir/releases/tag/v1.8.2) (or a later 1.x entry if one ends up being released) if that's not the case.
