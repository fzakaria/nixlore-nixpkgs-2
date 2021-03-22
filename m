From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_systemd:_allow_custom_unit_folders_to_be_config?= =?utf-8?q?ured_with_SYSTEMD=5FUNIT=E2=80=A6?=
Date: Mon, 22 Mar 2021 09:08:05 +0000
Message-ID: <116455.rc598534218@nixpkgs.nixlore.dev>
In-Reply-To: <116455.patch.5c8ed06fc9db@nixpkgs.nixlore.dev>
References: <116455@nixpkgs.nixlore.dev> <116455.patch.5c8ed06fc9db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116455#discussion_r598534218
X-GitHub-Login: arianvp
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

Hmm this is the only thing I'm not overly fond of. I don't think we should be creating these arbitrary directories in stage-2.  Especially if people make typos etc.

what's wrong with requiring that those directories already exist in the first place?
