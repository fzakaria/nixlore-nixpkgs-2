From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.lenovo-legion: init at 2023-04-02-16-53-51
Date: Thu, 27 Apr 2023 15:02:54 +0000
Message-ID: <228506.rc1179301806@nixpkgs.nixlore.dev>
In-Reply-To: <228506.rc1179267677@nixpkgs.nixlore.dev>
References: <228506@nixpkgs.nixlore.dev> <228506.rc1179267677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228506#discussion_r1179301806
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lenovo-legion/default.nix b/pkgs/os-specific/linux/lenovo-legion/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    "INSTALLDIR=${placeholder "out"}/lib/modules/${kernel.modDirVersion}"
> +    "MODDESTDIR=${placeholder "out"}/${kernel.modDirVersion}/kernel/drivers/platform/x86"
> +    "DKMSDIR=${placeholder "out"}/lib/modules/${kernel.modDirVersion}/misc"
> +  ];
> +
> +  nativeBuildInputs = kernel.moduleBuildDependencies;
> +
> +  preBuild = "cd kernel_module";

I tried this as well @SuperSandro2000 and it doesn't seem to work
```
> source root is source/kernel_module
> chmod: cannot access 'source/kernel_module': No such file or directory
```
