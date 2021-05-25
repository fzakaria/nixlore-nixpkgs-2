From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] girara: fix build on darwin
Date: Tue, 25 May 2021 06:42:26 +0000
Message-ID: <124337.rc638497814@nixpkgs.nixlore.dev>
In-Reply-To: <124337.patch.bf9b83075f32@nixpkgs.nixlore.dev>
References: <124337@nixpkgs.nixlore.dev> <124337.patch.bf9b83075f32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124337#discussion_r638497814
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/girara/default.nix b/pkgs/applications/misc/girara/default.nix
> @@ -12,7 +12,17 @@ stdenv.mkDerivation rec {
> [...]
> +    meson
> +    ninja
> +    pkg-config
> +    gettext
> +    check
> +    dbus
> +  ] ++ lib.optionals (!stdenv.isDarwin) [
> +    xvfb-run

Belongs to `checkInputs`.
