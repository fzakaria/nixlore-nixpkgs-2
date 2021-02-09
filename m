From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlp: init at 2.4.6
Date: Tue, 09 Feb 2021 14:28:48 +0000
Message-ID: <91291.rc572929204@nixpkgs.nixlore.dev>
In-Reply-To: <91291.rc572466073@nixpkgs.nixlore.dev>
References: <91291@nixpkgs.nixlore.dev> <91291.rc572466073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91291#discussion_r572929204
X-GitHub-Login: SuperSandro2000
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

This way you can mix qt versions.

> This is in the python package and gets qt5 from libsForQt5, so it's synchronized.

I am not fully sure this is the case. I would be more confident if you would use qttools directly.
