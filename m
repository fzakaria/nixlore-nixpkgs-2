From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmTools: Fix missing backing format in runInLinuxImage
Date: Thu, 28 Oct 2021 21:18:32 +0000
Message-ID: <143237.rc738782538@nixpkgs.nixlore.dev>
In-Reply-To: <143237.patch.9bf244964dce@nixpkgs.nixlore.dev>
References: <143237@nixpkgs.nixlore.dev> <143237.patch.9bf244964dce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143237#discussion_r738782538
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/test.nix b/pkgs/build-support/vm/test.nix
> @@ -28,10 +28,10 @@ with vmTools;
> [...]
>      src = patchelf.src;
> -    diskImage = diskImages.ubuntu1204i386;
> +    diskImage = diskImages.ubuntu1804i386;
> +    diskImageFormat = "qcow2";
>      memSize = 512;
> -    prePhases = [ sysInfoPhase ];
> -    sysInfoPhase = ''
> +    postHook = ''

Why postHook? #143473
