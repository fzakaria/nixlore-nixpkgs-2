From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 250.4 -> 251.3
Date: Thu, 28 Jul 2022 06:25:24 +0000
Message-ID: <179681.rc931825603@nixpkgs.nixlore.dev>
In-Reply-To: <179681.rc915521423@nixpkgs.nixlore.dev>
References: <179681@nixpkgs.nixlore.dev> <179681.rc915521423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179681#discussion_r931825603
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -163,28 +163,13 @@ stdenv.mkDerivation {
> [...]
> +    ./0014-systemd-sleep-execute-scripts-in-etc-systemd-system-.patch
> +    ./0015-kmod-static-nodes.service-Update-ConditionFileNotEmp.patch
> +    ./0016-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
> +    ./0017-pkg-config-derive-prefix-from-prefix.patch
> +    ./0018-inherit-systemd-environment-when-calling-generators.patch
>    ] ++ lib.optional stdenv.hostPlatform.isMusl (
>      let
>        oe-core = fetchzip {

@alyssais: it's in master, and musl is failing.  It doesn't suffice to simply drop the subset that doesn't apply.
