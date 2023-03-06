From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] separate-debug-info.sh: succeed when output only contains static libs
Date: Mon, 06 Mar 2023 19:16:43 +0000
Message-ID: <219683.rc1126917236@nixpkgs.nixlore.dev>
In-Reply-To: <219683.r1327043031@nixpkgs.nixlore.dev>
References: <219683@nixpkgs.nixlore.dev> <219683.r1327043031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219683#discussion_r1126917236
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -331,6 +331,17 @@ isELF() {
> [...]
> +    local fd
> +    local magic
> +    exec {fd}< "$fn"
> +    read -r -N 8 -u "$fd" magic
> +    exec {fd}<&-
> +    if [ "$magic" = $'!<arch>\n' ]; then return 0; else return 1; fi
> +}
> +

Need for these helpers feels like a workaround. I suggest avoiding them if possible.
