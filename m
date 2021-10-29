From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmTools: Fix missing backing format in runInLinuxImage
Date: Fri, 29 Oct 2021 14:11:58 +0000
Message-ID: <143237.rc739269180@nixpkgs.nixlore.dev>
In-Reply-To: <143237.rc738782538@nixpkgs.nixlore.dev>
References: <143237@nixpkgs.nixlore.dev> <143237.rc738782538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143237#discussion_r739269180
X-GitHub-Login: ck3d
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

The attribute postHook is evaluated in runInLinuxImage:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/vm/default.nix#L402

Can you recommend another attribute?
