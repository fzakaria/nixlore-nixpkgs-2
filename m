From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/generations-dir: Improve symlinking in `/boot`
Date: Mon, 31 Oct 2022 11:02:37 +0000
Message-ID: <198728.rc1009288277@nixpkgs.nixlore.dev>
In-Reply-To: <198728.patch.0fd9962b3991@nixpkgs.nixlore.dev>
References: <198728@nixpkgs.nixlore.dev> <198728.patch.0fd9962b3991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198728#discussion_r1009288277
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generations-dir/generations-dir-builder.sh b/nixos/modules/system/boot/loader/generations-dir/generations-dir-builder.sh
> @@ -62,25 +63,29 @@ addEntry() {
>      if test -n "@copyKernels@"; then
>          copyToKernelsDir $kernel; kernel=$result
>          copyToKernelsDir $initrd; initrd=$result
> +        relative="r"

We should initialise this variable to an empty string to avoid pollution from the environment.
