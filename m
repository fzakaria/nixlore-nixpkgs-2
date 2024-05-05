From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] edac-utils: unstable-2015-01-07 -> unstable-2023-01-30
Date: Sun, 05 May 2024 15:31:45 +0000
Message-ID: <234603.rc1590341617@nixpkgs.nixlore.dev>
In-Reply-To: <234603.rc1590338262@nixpkgs.nixlore.dev>
References: <234603@nixpkgs.nixlore.dev> <234603.rc1590338262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234603#discussion_r1590341617
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/edac-utils/default.nix b/pkgs/os-specific/linux/edac-utils/default.nix
> @@ -1,32 +1,47 @@
> [...]
> +    perl
> +  ];
>  
> -  configureFlags = [
> -    "--sysconfdir=/etc"
> -    "--localstatedir=/var"
> +  buildInputs = [
> +    perl # for patchShebangsAuto

>If it's for patchShebangsAuto, that runs in fixupPhase, so for that, the one in nativeBuildInputs would be enough.

It's not enough when cross-compiling (and we also set strictDeps). Perhaps we can run patchShebangs with HOST_PATH explicitly to make it clear?
