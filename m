From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Thu, 24 Mar 2022 11:18:59 +0000
Message-ID: <164943.rc834196298@nixpkgs.nixlore.dev>
In-Reply-To: <164943.patch.b7c62b8238db@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.patch.b7c62b8238db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r834196298
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -382,6 +391,22 @@ in rec {
>          '';
>      };
>  
> +  initrdServiceToUnit = name: def:

This only differs from the `serviceToUnit` definition above in not setting the `X-ReloadIfChanged/X-RestartIfChanged` fields, no? Is there any harm in having these fields around?

 - If there is, could the `initrdServiceToUnit` be a function moved to `nixos/modules/system/boot/systemd/initrd.nix`?
 - If there is not, could we just use `serviceToUnit` there?
