From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add isMachO helper function
Date: Sun, 15 Aug 2021 01:05:21 +0000
Message-ID: <133808.rc689011467@nixpkgs.nixlore.dev>
In-Reply-To: <133808.rc688830268@nixpkgs.nixlore.dev>
References: <133808@nixpkgs.nixlore.dev> <133808.rc688830268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133808#discussion_r689011467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -199,6 +199,29 @@ isELF() {
> [...]
> 
> +# Return success if the specified file is a Mach-O object.
> +isMachO() {
> +    local fn="$1"
> +    local fd
> +    local magic
> +    exec {fd}< "$fn"
> +    read -r -n 4 -u "$fd" magic

> $ file ~/.nix-profile/bin/nix | grep -q 'Mach-O'

Doing this would be dirt cheap and would require zero maintenance.
