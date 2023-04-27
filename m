From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.lenovo-legion: init at 2023-04-02-16-53-51
Date: Thu, 27 Apr 2023 14:59:36 +0000
Message-ID: <228506.rc1179296667@nixpkgs.nixlore.dev>
In-Reply-To: <228506.rc1179268906@nixpkgs.nixlore.dev>
References: <228506@nixpkgs.nixlore.dev> <228506.rc1179268906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228506#discussion_r1179296667
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lenovo-legion/default.nix b/pkgs/os-specific/linux/lenovo-legion/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  preBuild = "cd kernel_module";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/platform/x86
> +    install -p -D -m 444 *.ko $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/platform/x86

I did this while figuring out how to make it work, looks like with the correct Make variables we can remove this custom install part.
