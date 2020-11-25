From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyqtgraph: use PyQt5 and enable tests
Date: Wed, 25 Nov 2020 23:41:15 +0000
Message-ID: <102100.rc530695473@nixpkgs.nixlore.dev>
In-Reply-To: <102100.patch.dd56df4211e6@nixpkgs.nixlore.dev>
References: <102100@nixpkgs.nixlore.dev> <102100.patch.dd56df4211e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102100#discussion_r530695473
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtgraph/default.nix b/pkgs/development/python-modules/pyqtgraph/default.nix
> @@ -1,24 +1,49 @@
> [...]
> +    rev = "pyqtgraph-${version}";
> +    sha256 = "03fvpkqdn80ni51msvyivmghw41qk4vplwdqndkvzzzlppimdjbn";
>    };
>  
> -  propagatedBuildInputs = [ scipy numpy pyqt4 pyopengl ];
> +  propagatedBuildInputs = [ numpy pyqt5 scipy pyopengl h5py ];
> +
> +  checkInputs = [ pytest ];

Please use pytestCheckHook.
