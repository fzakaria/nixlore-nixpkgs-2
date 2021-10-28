From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Pantheon updates 2021-10-27
Date: Thu, 28 Oct 2021 16:06:58 +0000
Message-ID: <143314.rc738543847@nixpkgs.nixlore.dev>
In-Reply-To: <143314.patch.7dd57213b388@nixpkgs.nixlore.dev>
References: <143314@nixpkgs.nixlore.dev> <143314.patch.7dd57213b388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143314#discussion_r738543847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/desktop/gala/default.nix b/pkgs/desktops/pantheon/desktop/gala/default.nix
> @@ -38,11 +40,16 @@ stdenv.mkDerivation rec {
> [...]
> -    updateScript = nix-update-script {
> -      attrPath = "pantheon.${pname}";
> -    };
> -  };
> +  patches = [
> +    ./plugins-dir.patch
> +    # Multitasking view: Don't use smooth scroll events to handle mouse wheel
> +    # Avoid breaking the multitasking view scroll once xf86-input-libinput 1.2.0 lands

Just for reference https://github.com/NixOS/nixpkgs/pull/141086
