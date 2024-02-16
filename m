From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] auto-cpufreq: 1.9.9 -> 2.2.0
Date: Fri, 16 Feb 2024 08:03:40 +0000
Message-ID: <258684.rc1492089614@nixpkgs.nixlore.dev>
In-Reply-To: <258684.patch.c5751ac9bfe3@nixpkgs.nixlore.dev>
References: <258684@nixpkgs.nixlore.dev> <258684.patch.c5751ac9bfe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258684#discussion_r1492089614
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/auto-cpufreq/default.nix b/pkgs/tools/system/auto-cpufreq/default.nix
> @@ -1,17 +1,24 @@
> [...]
>    };
>  
> -  propagatedBuildInputs = with python3Packages; [ setuptools-git-versioning click distro psutil ];
> +  nativeBuildInputs = [ wrapGAppsHook gobject-introspection ];
> +
> +  buildInputs = [ gtk3 python3Packages.poetry-core ];
> +
> +  propagatedBuildInputs = with python3Packages; [ setuptools click distro psutil pygobject3 poetry-dynamic-versioning];

```suggestion
  nativeBuildInputs = [ 
    gobject-introspection
    wrapGAppsHook
  ];

  buildInputs = [ 
    gtk3 
    python3Packages.poetry-core
  ];

  propagatedBuildInputs = with python3Packages; [ 
    click 
    distro 
    psutil 
    pygobject3 
    poetry-dynamic-versioning
    setuptools 
  ];
```
