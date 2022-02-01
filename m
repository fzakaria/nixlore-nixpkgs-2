From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: Fix AMD APU for Prime Sync
Date: Tue, 01 Feb 2022 16:55:01 +0000
Message-ID: <153091.rc796801634@nixpkgs.nixlore.dev>
In-Reply-To: <153091.rc796252159@nixpkgs.nixlore.dev>
References: <153091@nixpkgs.nixlore.dev> <153091.rc796252159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153091#discussion_r796801634
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -249,7 +249,7 @@ in
>        modules = optional (igpuDriver == "amdgpu") [ pkgs.xorg.xf86videoamdgpu ];
>        deviceSection = ''
>          BusID "${igpuBusId}"
> -        ${optionalString syncCfg.enable ''Option "AccelMethod" "none"''}
> +        ${optionalString (syncCfg.enable && igpuDriver != "amdgpu") ''Option "AccelMethod" "none"''}

I do not. This is was something that was carried over from the initial code. It *might've* been on the Arch wiki since I do recall seeing something like this somewhere once upon a time.

https://github.com/NixOS/nixpkgs/pull/42846/files
