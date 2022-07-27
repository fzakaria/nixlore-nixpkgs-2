From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breath-theme: init at unstable-2022-12-22
Date: Wed, 27 Jul 2022 22:24:16 +0000
Message-ID: <183129.rc931628734@nixpkgs.nixlore.dev>
In-Reply-To: <183129.rc931601785@nixpkgs.nixlore.dev>
References: <183129@nixpkgs.nixlore.dev> <183129.rc931601785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183129#discussion_r931628734
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/breath/default.nix b/pkgs/data/themes/breath/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    extra-cmake-modules
> +  ];
> +
> +  cmakeFlags = [ "-DBUILD_PLASMA_THEMES=ON -DBUILD_SDDM_THEME=ON" ];
> +
> +  passthru.updateScript = gitUpdater { inherit pname version; };

Testing it with `passthru.updateScript = nix-update-script { attrPath = pname; };` and `nix-shell maintainers/scripts/update.nix --argstr package breath-theme --show-trace` seems to error as it can't find any git tags. `gitUpdater` also doesn't seem to work though.

Since neither seem to work, I may just remove it anyways.
