From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 250.4 -> 251.3
Date: Tue, 12 Jul 2022 13:20:39 +0000
Message-ID: <179681.rc918961629@nixpkgs.nixlore.dev>
In-Reply-To: <179681.rc915521423@nixpkgs.nixlore.dev>
References: <179681@nixpkgs.nixlore.dev> <179681.rc915521423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179681#discussion_r918961629
X-GitHub-Login: alyssais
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

Usually I'd plan on updating the Musl patches myself after the main systemd PR was merged (to avoid friction, since most of our systemd maintainers don't want to have to think about Musl), but you could also incorporate them into this PR if you'd prefer.
