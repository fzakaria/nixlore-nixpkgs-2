From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cagebreak: init at 1.4.2
Date: Mon, 05 Oct 2020 22:41:10 +0000
Message-ID: <99604.rc499910928@nixpkgs.nixlore.dev>
In-Reply-To: <99604.rc499323544@nixpkgs.nixlore.dev>
References: <99604@nixpkgs.nixlore.dev> <99604.rc499323544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99604#discussion_r499910928
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/cagebreak/default.nix b/pkgs/applications/window-managers/cagebreak/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  mesonBuildType = "release";
> +
> +  postInstall = ''
> +    mkdir -p $contrib/share/cagebreak
> +    cp $src/examples/config $contrib/share/cagebreak/config
> +  '';
> +
> +  postFixup = stdenv.lib.optionalString (xwayland != null) ''

The xwayland server is started by wlroots' libraries so no calls to the xserver binary take place in cagebreak.
The sway module requires xwayland in its `extraPackages` otherwise it fails to start the xwayland backend.
