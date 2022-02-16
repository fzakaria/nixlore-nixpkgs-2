From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-theme-switcher: init at 0.1
Date: Wed, 16 Feb 2022 01:45:00 +0000
Message-ID: <160183.rc807464003@nixpkgs.nixlore.dev>
In-Reply-To: <160183.patch.50e6588e384b@nixpkgs.nixlore.dev>
References: <160183@nixpkgs.nixlore.dev> <160183.patch.50e6588e384b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160183#discussion_r807464003
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plasma-theme-switcher/default.nix b/pkgs/applications/misc/plasma-theme-switcher/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildInputs = [ qtbase kdeFrameworks.plasma-framework ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    extra-cmake-modules
> +  ];
> +
> +  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" "-DCMAKE_INSTALL_PREFIX=" ];

`DCMAKE_BUILD_TYPE` is implicitly set by cmake already. Also, I dont think the `DCMAKE_INSTALL_PREFIX` option does anything, since `installPhase` is overwritten.
```suggestion
```
