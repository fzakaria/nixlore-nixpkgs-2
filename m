From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Wed, 13 Apr 2022 06:53:15 +0000
Message-ID: <161788.rc849137735@nixpkgs.nixlore.dev>
In-Reply-To: <161788.rc848761991@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.rc848761991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r849137735
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares-nixos-extensions/default.nix b/pkgs/tools/misc/calamares-nixos-extensions/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "vlinkz";
> +    repo = "calamares-nixos-extensions";
> +    rev = "0.1.1";
> +    sha256 = "3R+a0H8SR1wt9rlVGru2OGyzf6F8GLfPZanNfBCeJ1A=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/{lib,share}/calamares

Generally, the argument is sharing code with other downstreams but that does not apply here. Though it might still be beneficial to keep the installation script near the installed files, since it will be less likely for them to get out of sync that way. Also it will make for a slightly cleaner Nixpkgs expression.
