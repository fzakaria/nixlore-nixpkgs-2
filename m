From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlp: init at 2.4.6
Date: Tue, 09 Feb 2021 12:59:00 +0000
Message-ID: <91291.rc572863567@nixpkgs.nixlore.dev>
In-Reply-To: <91291.rc572466073@nixpkgs.nixlore.dev>
References: <91291@nixpkgs.nixlore.dev> <91291.rc572466073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91291#discussion_r572863567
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

Why? This is in the python package and gets qt5 from libsForQt5, so it's synchronized. Though, I also accidentally include qttools as a dependency in the outer package without using it there.

I see mainly four main options:

1. Make everything one package. → rebuild necessary on every runtime dep change
2. Put `lib.nix` into the closure of the outer package in `default.nix`. → compromises clearly visible distinction between runtime and compile time stuff
3. Make `lib.nix` a function of `qttools`. → additional dependence between the two files – isn't this more complicated?
4. Leave as is.
