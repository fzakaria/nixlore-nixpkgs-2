From: "onixie" <onixie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multus-cni: init at 3.7.1
Date: Sun, 09 May 2021 15:53:04 +0000
Message-ID: <122157.rc628908694@nixpkgs.nixlore.dev>
In-Reply-To: <122157.rc628795510@nixpkgs.nixlore.dev>
References: <122157@nixpkgs.nixlore.dev> <122157.rc628795510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122157#discussion_r628908694
X-GitHub-Login: onixie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/multus-cni/default.nix b/pkgs/applications/networking/cluster/multus-cni/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ];
> +
> +  preInstall = ''
> +      mv $GOPATH/bin/cmd $GOPATH/bin/multus
> +  '';
> +
> +  vendorSha256 = null;
> +  doCheck = false;

The test suite from multus-cni assumes an existing k8s cluster ready at local. This assumption does not always hold  especially when we can only build the package, such as using nixops in a non-nixos linux distro.

BTW, I've been verifying multus-cni (although the master rev) in a real use case for 1+ years in a project.
https://github.com/onixie/nikops/blob/master/src/addons/multus-cni.nix
