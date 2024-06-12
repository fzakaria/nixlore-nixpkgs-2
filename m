From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fancy-motd: unstable-2022-06-06 -> unstable-2022-11-08
Date: Wed, 12 Jun 2024 20:41:19 +0000
Message-ID: <185611.rc1637058863@nixpkgs.nixlore.dev>
In-Reply-To: <185611.patch.4fd5da3781ed@nixpkgs.nixlore.dev>
References: <185611@nixpkgs.nixlore.dev> <185611.patch.4fd5da3781ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185611#discussion_r1637058863
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/fancy-motd/default.nix b/pkgs/tools/system/fancy-motd/default.nix
> @@ -1,21 +1,21 @@
> [...]
>  
> -  buildInputs = [ bc curl figlet fortune gawk iproute2 ];
> +  buildInputs = [ bc curl figlet fortune gawk iproute2 lm_sensors ];
>  
>    postPatch = ''
>      substituteInPlace motd.sh \
> -      --replace 'BASE_DIR="$(dirname "$(readlink -f "$0")")"' "BASE_DIR=\"$out/lib\""
> +      --replace 'BASE_DIR=$(dirname "$(readlink -f "$0")")' "BASE_DIR=\"$out/lib\""

Why is this change needed?
