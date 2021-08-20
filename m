From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add isMachO helper function
Date: Fri, 20 Aug 2021 13:08:17 +0000
Message-ID: <133808.rc692932107@nixpkgs.nixlore.dev>
In-Reply-To: <133808.rc688830268@nixpkgs.nixlore.dev>
References: <133808@nixpkgs.nixlore.dev> <133808.rc688830268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133808#discussion_r692932107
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

`file` is not part of stdenv, adding it there is not dirt cheap. You can find any PR for file and see that it's not an stdenv rebuild. Sending people down that path is not respectful of their time, would you agree @SuperSandro2000?
