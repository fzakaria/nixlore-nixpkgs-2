From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyqtgraph: use PyQt5 and enable tests
Date: Fri, 30 Oct 2020 09:59:40 +0000
Message-ID: <102100.rc514985689@nixpkgs.nixlore.dev>
In-Reply-To: <102100.rc514721841@nixpkgs.nixlore.dev>
References: <102100@nixpkgs.nixlore.dev> <102100.rc514721841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102100#discussion_r514985689
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtgraph/default.nix b/pkgs/development/python-modules/pyqtgraph/default.nix
> @@ -1,24 +1,49 @@
> [...]
> +  propagatedBuildInputs = [ numpy pyqt5 scipy pyopengl h5py ];
> +
> +  checkInputs = [ pytest ];
> +
> +  checkPhase = with pkgs.qt5; ''
> +    export QT_PLUGIN_PATH="${qtbase.bin}/${qtbase.qtPluginPrefix}"
> +    export QT_QPA_PLATFORM=offscreen
> +

Sorry it was a bit late. You should add an ``stdenv.lib.optionals stdenv.isDarwin`` to not export the var on every platform.
