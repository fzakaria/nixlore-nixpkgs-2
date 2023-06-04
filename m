From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrtlsdr: 0.2.7 -> 0.2.93
Date: Sun, 04 Jun 2023 10:38:35 +0000
Message-ID: <235721.rc1216531855@nixpkgs.nixlore.dev>
In-Reply-To: <235721.patch.87354cb64027@nixpkgs.nixlore.dev>
References: <235721@nixpkgs.nixlore.dev> <235721.patch.87354cb64027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235721#discussion_r1216531855
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrtlsdr/default.nix b/pkgs/development/python-modules/pyrtlsdr/default.nix
> @@ -3,32 +3,19 @@
> [...]
> -    (fetchpatch {
> -      url = "${meta.homepage}/commit/97dc3d0.patch";
> -      sha256 = "1v1j0n91jwpsiam2j34yj71z4h39cvk4gi4565zgjrzsq6xr93i0";
> -    })
> -  ];
> -
> -  nativeBuildInputs = [ m2r ];
> +  propagatedBuildInputs = [ setuptools ];

This is only needed at build time?
```suggestion
  nativeBuildInputs = [ setuptools ];
```
