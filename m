From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 253.3 -> 253.5
Date: Fri, 02 Jun 2023 21:22:07 +0000
Message-ID: <229610.rc1214853300@nixpkgs.nixlore.dev>
In-Reply-To: <229610.patch.17fa0e2fbf7a@nixpkgs.nixlore.dev>
References: <229610@nixpkgs.nixlore.dev> <229610.patch.17fa0e2fbf7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229610#discussion_r1214853300
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -174,23 +174,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ./0013-systemd-sleep-execute-scripts-in-etc-systemd-system-.patch
> +    ./0014-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
> +    ./0015-pkg-config-derive-prefix-from-prefix.patch
> +    ./0016-inherit-systemd-environment-when-calling-generators.patch
> +    ./0017-core-don-t-taint-on-unmerged-usr.patch
> +    ./0018-tpm2_context_init-fix-driver-name-checking.patch
> +    ./0020-bootctl-also-print-efi-files-not-owned-by-systemd-in.patch
>      (fetchpatch {

When we remove this patch for 253.5, we should remember to move the comment to the corresponding test: https://github.com/NixOS/nixpkgs/blob/staging/nixos/tests/systemd-boot.nix#L255
