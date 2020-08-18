From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Tue, 18 Aug 2020 18:50:37 +0000
Message-ID: <95412.rc472409541@nixpkgs.nixlore.dev>
In-Reply-To: <95412.rc471446478@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev> <95412.rc471446478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#discussion_r472409541
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/appmenu-gtk-module/default.nix b/pkgs/applications/misc/appmenu-gtk-module/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      url = "https://raw.githubusercontent.com/archlinux/svntogit-community/packages/appmenu-gtk-module/trunk/80-appmenu-gtk-module";
> +      sha256 = "1g4zjqnr89achb8k97j26f0dl8wy7afm4dbdmmq60mdqlx76q02c";
> +};
> +in
> +stdenv.mkDerivation {
> +  pname = "appmenu-gtk-module";
> +  version = "0.7.3.2";
> +  src = fetchFromGitLab {

I tried adding this but ending up disabling the line because it resulted in build error:

> building '/nix/store/jsbpc067ahrylvy2s6ymqn8gxwn70gjy-source.drv'...
> 
> trying https://gitlab.com/api/v4/projects/rilian-la-te%2Fvala-panel-appmenu/repository/archive.tar.gz?sha=0.7.3.2
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> curl: (22) The requested URL returned error: 404
> error: cannot download source from any mirror
> builder for '/nix/store/jsbpc067ahrylvy2s6ymqn8gxwn70gjy-source.drv' failed with exit code 1
> cannot build derivation '/nix/store/2zcvfl8dmw7pvviylc81a5098vbr72pz-appmenu-gtk-module-0.7.3.2.drv': 1 dependencies couldn't be built
> cannot build derivation '/nix/store/kb4ks0xmvdx8g7vf14ryqzbv44fpy5qr-system-path.drv': 1 dependencies couldn't be built
> cannot build derivation '/nix/store/iqkirandk9244dgx0my2bdyhw6xvmdqz-nixos-system-louis-t25-20.09.git.966e6d44f6fM.drv': 1 dependencies couldn't be built
> error: build of '/nix/store/iqkirandk9244dgx0my2bdyhw6xvmdqz-nixos-system-louis-t25-20.09.git.966e6d44f6fM.drv' failed
