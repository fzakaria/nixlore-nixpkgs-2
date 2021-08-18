From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] premid: init at 2.3.2
Date: Wed, 18 Aug 2021 09:59:04 +0000
Message-ID: <134316.rc691089210@nixpkgs.nixlore.dev>
In-Reply-To: <134316.rc689528800@nixpkgs.nixlore.dev>
References: <134316@nixpkgs.nixlore.dev> <134316.rc689528800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134316#discussion_r691089210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/premid/default.nix b/pkgs/applications/misc/premid/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +, libX11, libXScrnSaver, libXcomposite, libXcursor, libXdamage, libXext
> +, libXfixes, libXi, libXrandr, libXrender, libXtst, libxcb, libxshmfence
> +, mesa, nspr, nss, pango, systemd, libappindicator-gtk3, libdbusmenu
> +}:
> +
> +let
> +  name = "PreMiD";
> +in stdenv.mkDerivation rec {

I meant do we need that variable at all? I don't think it will change anytime soon and we could just hardcode the value everywhere it is used. It makes the code easier to read and understand and compare to upstreams instructions.
