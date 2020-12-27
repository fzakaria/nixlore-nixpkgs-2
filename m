From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Sun, 27 Dec 2020 22:31:01 +0000
Message-ID: <102512.rc549171775@nixpkgs.nixlore.dev>
In-Reply-To: <102512.patch.aa691f07224b@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev> <102512.patch.aa691f07224b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#discussion_r549171775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/decklink/default.nix b/pkgs/os-specific/linux/decklink/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  KERNELDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
> +  INSTALL_MOD_PATH = placeholder "out";
> +
> +  nativeBuildInputs =  kernel.moduleBuildDependencies;
> +
> +  setSourceRoot = ''
> +    tar xf Blackmagic_Desktop_Video_Linux_11.6/other/x86_64/desktopvideo-11.6a26-x86_64.tar.gz
> +    sourceRoot=$NIX_BUILD_TOP/desktopvideo-11.6a26-x86_64/usr/src

```suggestion
    sourceRoot=$NIX_BUILD_TOP/desktopvideo-${version}-x86_64/usr/src
```
