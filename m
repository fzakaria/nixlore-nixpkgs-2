From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Tue, 12 Sep 2023 13:24:51 +0000
Message-ID: <243242.rc1323041332@nixpkgs.nixlore.dev>
In-Reply-To: <243242.rc1322659038@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev> <243242.rc1322659038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#discussion_r1323041332
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -192,7 +199,6 @@ stdenv.mkDerivation (finalAttrs: {
>      ./0016-inherit-systemd-environment-when-calling-generators.patch
>      ./0017-core-don-t-taint-on-unmerged-usr.patch
>      ./0018-tpm2_context_init-fix-driver-name-checking.patch
> -    ./0019-bootctl-also-print-efi-files-not-owned-by-systemd-in.patch
>    ] ++ lib.optional stdenv.hostPlatform.isMusl (

It seems BTW we are lacking:

> -      (musl-patches + "/0026-src-boot-efi-efi-string.c-define-wchar_t-from-__WCHA.patch")

as the error is related to wchar redefinition stuff.
