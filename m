From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlp: init at 2.4.6
Date: Tue, 09 Feb 2021 17:12:46 +0000
Message-ID: <91291.rc573070974@nixpkgs.nixlore.dev>
In-Reply-To: <91291.rc572466073@nixpkgs.nixlore.dev>
References: <91291@nixpkgs.nixlore.dev> <91291.rc572466073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91291#discussion_r573070974
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openlp/lib.nix b/pkgs/applications/misc/openlp/lib.nix
> @@ -0,0 +1,101 @@
> [...]
> +  #     This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
> +  #
> +  #     Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx.
> +  #
> +  # See also https://discourse.nixos.org/t/qt-plugin-path-unset-in-test-phase/
> +
> +  #checkInputs = [ mock nose ];
> +  nativeBuildInputs = [ qt5.qttools ];

I investigated: It is in principle synchronized since 2e9c639cb2a7ddf74956da2a945f8c9420f51297, but not in `pythonPackages.callPackage` because this is in another scope (see https://github.com/NixOS/nixpkgs/pull/102168#issuecomment-776090401).

But using `qt5` still doesn't add any problem: It is already there by using pyqt5. If pyqt5 (so pythonPackages) uses another qt version than the rest of the package you are totally screwed anyway. The only way to override qt consistently in a python+qt5 package is to override nixpkgs as described in the comment referenced above.
