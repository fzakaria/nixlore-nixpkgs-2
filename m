From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.lenovo-legion: init at 2023-04-02-16-53-51
Date: Thu, 27 Apr 2023 18:16:00 +0000
Message-ID: <228506.rc1179532111@nixpkgs.nixlore.dev>
In-Reply-To: <228506.rc1179267677@nixpkgs.nixlore.dev>
References: <228506@nixpkgs.nixlore.dev> <228506.rc1179267677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228506#discussion_r1179532111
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

It looks like the folder is named `LenovoLegionLinux-main2023-04-02-16-53-51` which is `repo name - tag`, maybe I can just use `fetchFromGitHub` instead
