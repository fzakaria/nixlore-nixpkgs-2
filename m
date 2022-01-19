From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (nixos/system/boot): make stage-2 respect `boot.initrd.verbose` flag
Date: Wed, 19 Jan 2022 13:02:41 +0000
Message-ID: <155622.rc787722595@nixpkgs.nixlore.dev>
In-Reply-To: <155622.patch.08fc6a75c165@nixpkgs.nixlore.dev>
References: <155622@nixpkgs.nixlore.dev> <155622.patch.08fc6a75c165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155622#discussion_r787722595
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
> @@ -1,9 +1,15 @@
>  #! @shell@
>  
>  systemConfig=@systemConfig@
> +verbose="@verbose@"

I think there still needs to be a boot.verbose flag added to stage-2.nix, similar to how it's done in stage-1.nix. Maybe it's a good idea to re-use the value of boot.initrd.verbose? I left this change out to get some feedback!
