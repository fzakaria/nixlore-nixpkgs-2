From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add isMachO helper function
Date: Sun, 15 Aug 2021 19:51:12 +0000
Message-ID: <133808.rc689135431@nixpkgs.nixlore.dev>
In-Reply-To: <133808.rc688830268@nixpkgs.nixlore.dev>
References: <133808@nixpkgs.nixlore.dev> <133808.rc688830268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133808#discussion_r689135431
X-GitHub-Login: veprbl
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

> Here are the `isELF` usages:

Yes, so the reason to have isELF in stdenv is for use inside the setup hooks. Same is the plan for isMachO.
