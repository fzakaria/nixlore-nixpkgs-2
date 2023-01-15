From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix tpm2 driver init
Date: Sun, 15 Jan 2023 13:11:04 +0000
Message-ID: <210896.rc1070591194@nixpkgs.nixlore.dev>
In-Reply-To: <210896.patch.568d6fca33da@nixpkgs.nixlore.dev>
References: <210896@nixpkgs.nixlore.dev> <210896.patch.568d6fca33da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210896#discussion_r1070591194
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0019-tpm2_context_init-fix-driver-name-checking.patch b/pkgs/os-specific/linux/systemd/0019-tpm2_context_init-fix-driver-name-checking.patch
> @@ -0,0 +1,28 @@
> +From 4f5a1c2c7409dee9a8e81f75141a4fd9dd889af7 Mon Sep 17 00:00:00 2001
> +From: Nick Cao <nickcao@nichi.co>
> +Date: Sun, 15 Jan 2023 20:15:55 +0800
> +Subject: [PATCH] tpm2_context_init: fix driver name checking
> +
> +"libtss2-tcti-" is patched into "/nix/store/xxxxxxxxx-tpm2-tss-3.2.0/lib/libtss2-tcti-",
> +resulting in the concated filename being an absolute path, tripping
> +checks in filename_is_valid

Can you add some description here, that the string in L18 of the patch gets patched to an absolute path, or maybe even do part of the transformation in that patch, to make this less confusing?
