From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc: Rework make-etc.sh
Date: Thu, 22 Jul 2021 11:53:33 +0000
Message-ID: <131035.rc674727369@nixpkgs.nixlore.dev>
In-Reply-To: <131035.rc674726216@nixpkgs.nixlore.dev>
References: <131035@nixpkgs.nixlore.dev> <131035.rc674726216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131035#discussion_r674727369
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/make-etc.sh b/nixos/modules/system/etc/make-etc.sh
> @@ -1,45 +1,57 @@
> [...]
> -            echo "duplicate entry $target -> $source"
> -            if test "$(readlink $out/etc/$target)" != "$source"; then
> -                echo "mismatched duplicate entry $(readlink $out/etc/$target) <-> $source"
> -                exit 1
> +            echo "duplicate entry $target -> $src"
> +            if [ "$(readlink "$out/etc/$target")" != "$src" ]; then
> +                echo "mismatched duplicate entry $(readlink "$out/etc/$target") <-> $src"
> +                ret=1

So we can collect all errors and display them together at the end (see my commit message)
