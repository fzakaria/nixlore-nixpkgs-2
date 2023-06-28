From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luks: offer rekeying procedure at early boot time
Date: Wed, 28 Jun 2023 21:32:07 +0000
Message-ID: <240411.rc1245792890@nixpkgs.nixlore.dev>
In-Reply-To: <240411.patch.1be0a1f2f021@nixpkgs.nixlore.dev>
References: <240411@nixpkgs.nixlore.dev> <240411.patch.1be0a1f2f021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240411#discussion_r1245792890
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -222,6 +229,9 @@ for o in $(cat /proc/cmdline); do
>          boot.panic_on_fail|stage1panic=1)
>              panicOnFail=1
>              ;;
> +        nixos.rekey)

Do we really want this? Looks like a feature creeping in that might be hard/annoying to get rid of again.
