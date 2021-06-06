From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: symlink components needed for compilation to default places
Date: Sun, 06 Jun 2021 01:11:08 +0000
Message-ID: <125830.rc646056039@nixpkgs.nixlore.dev>
In-Reply-To: <125830.rc646036056@nixpkgs.nixlore.dev>
References: <125830@nixpkgs.nixlore.dev> <125830.rc646036056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125830#discussion_r646056039
X-GitHub-Login: ravenjoad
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

I wasn't sure that the locations they end up were actually right, so I symlinked them, just to be safe.
