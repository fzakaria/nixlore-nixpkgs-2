From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: symlink components needed for compilation to default places
Date: Sat, 05 Jun 2021 21:05:28 +0000
Message-ID: <125830.rc646036056@nixpkgs.nixlore.dev>
In-Reply-To: <125830.patch.d30952788bc7@nixpkgs.nixlore.dev>
References: <125830@nixpkgs.nixlore.dev> <125830.patch.d30952788bc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125830#discussion_r646036056
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/verilator/default.nix b/pkgs/applications/science/electronics/verilator/default.nix
> @@ -26,6 +26,13 @@ stdenv.mkDerivation rec {
>        src/vlcovgen
>    '';
>  
> +  # Tools that are built during build phase, but need to be manually linked or
> +  # copied to the correct location.
> +  postInstall = ''
> +    ln -s $out/share/verilator/include $out/include
> +    ln -s $out/share/verilator/bin/verilator_includer $out/bin/verilator_includer

why not move them to the right location?
