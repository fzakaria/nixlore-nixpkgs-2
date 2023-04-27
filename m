From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.lenovo-legion: init at 2023-04-02-16-53-51
Date: Thu, 27 Apr 2023 15:00:25 +0000
Message-ID: <228506.rc1179298058@nixpkgs.nixlore.dev>
In-Reply-To: <228506.patch.77a95ebc947a@nixpkgs.nixlore.dev>
References: <228506@nixpkgs.nixlore.dev> <228506.patch.77a95ebc947a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228506#discussion_r1179298058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
> @@ -0,0 +1,40 @@
> [...]
> +    xorg.libxcb
> +    libsForQt5.qtbase
> +  ];
> +
> +  preBuild = "cd python/legion_linux";
> +
> +  postInstall = ''
> +    cp -r ./{legion.py,legion_cli.py,legion_gui.py} $out/lib/python3.10/site-packages

```suggestion
    cp -r ./{legion.py,legion_cli.py,legion_gui.py} $out/${python3.sitePackages}
```
this is important to change
