From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_systemd:_allow_custom_unit_folders_to_be_config?= =?utf-8?q?ured_with_SYSTEMD=5FUNIT=E2=80=A6?=
Date: Mon, 22 Mar 2021 12:28:42 +0000
Message-ID: <116455.rc598671332@nixpkgs.nixlore.dev>
In-Reply-To: <116455.rc598534218@nixpkgs.nixlore.dev>
References: <116455@nixpkgs.nixlore.dev> <116455.rc598534218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116455#discussion_r598671332
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
> @@ -165,8 +165,16 @@ exec 1>&$logOutFd 2>&$logErrFd
>  exec {logOutFd}>&- {logErrFd}>&-
>  
>  
> +# Create directories for the extra systemd unit paths, so that they can be
> +# used. A dangling directory in SYSTEMD_UNIT_PATH gets ignored by systemd.
> +for p in @extraSystemdUnitPaths@; do

I need to double check this, but what I noticed is that if this directory does not exists, then systemd ignores it. So if after booting this directory gets created, it will not work until the next reboot.

So upgrading from an old systemd release then requires you to reboot to get the `SYSTEMD_UNIT_PATH` setting working, and then another after the directory gets created.
