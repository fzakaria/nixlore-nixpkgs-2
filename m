From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zynaddsubfx: use zyn-fusion as default gui module
Date: Thu, 07 Jan 2021 13:53:23 +0000
Message-ID: <91674.rc553339653@nixpkgs.nixlore.dev>
In-Reply-To: <91674.r563496793@nixpkgs.nixlore.dev>
References: <91674@nixpkgs.nixlore.dev> <91674.r563496793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91674#discussion_r553339653
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zynaddsubfx/mruby-zest.nix b/pkgs/applications/audio/zynaddsubfx/mruby-zest.nix
> @@ -0,0 +1,114 @@
> [...]
> +  preBuild = if stdenv.isLinux then "unset LD" else null;
> +
> +  hardeningDisable = [ "fortify" ];
> +
> +  installPhase = ''
> +    mkdir -p "$out"
> +    make pack
> +    ln -s "$out/zest" "$out/zyn-fusion"

This should be moved into postInstall.
