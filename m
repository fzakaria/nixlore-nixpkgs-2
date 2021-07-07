From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: init at 1.0.0
Date: Wed, 07 Jul 2021 00:37:41 +0000
Message-ID: <129387.rc664959838@nixpkgs.nixlore.dev>
In-Reply-To: <129387.patch.6d8ce7e73f22@nixpkgs.nixlore.dev>
References: <129387@nixpkgs.nixlore.dev> <129387.patch.6d8ce7e73f22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129387#discussion_r664959838
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcamera/default.nix b/pkgs/development/libraries/libcamera/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    python3Packages.sphinx
> +    graphviz
> +    doxygen
> +  ];
> +
> +  mesonFlags = [ "-Dv4l2=true" ];
> +
> +  dontWrapQtApps = true;

I do not think anything will be wrapped when you do not add `wrapQtAppsHook` or the Qt `mkDerivation`.

And you would actually want the wrapping for the qcam app to work properly.

Though we might want to remove qt dependency from the default build to keep it lean, as qcam is mostly just a demo app IIUC.
