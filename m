From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: introduce `virtualisation.directBoot`
Date: Thu, 25 May 2023 19:44:33 +0000
Message-ID: <234034.rc1205939995@nixpkgs.nixlore.dev>
In-Reply-To: <234034.patch.610f60231fde@nixpkgs.nixlore.dev>
References: <234034@nixpkgs.nixlore.dev> <234034.patch.610f60231fde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234034#discussion_r1205939995
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -883,6 +929,11 @@ in
>            Otherwise, we recommend
>  
>              ${opt.writableStore} = false;
> +            ''
> +      ++ optional (cfg.directBoot.enable && cfg.useBootLoader)

Should this maybe just be forbidden, i.e. asserted? I can't think of a situation where this is sensible.
