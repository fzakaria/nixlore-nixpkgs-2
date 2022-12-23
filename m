From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: fix generate-sdk-packages.sh
Date: Fri, 23 Dec 2022 15:11:41 +0000
Message-ID: <205226.rc1056410957@nixpkgs.nixlore.dev>
In-Reply-To: <205226.rc1056396885@nixpkgs.nixlore.dev>
References: <205226@nixpkgs.nixlore.dev> <205226.rc1056396885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205226#discussion_r1056410957
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/generate-sdk-packages.sh b/pkgs/os-specific/darwin/apple-source-releases/generate-sdk-packages.sh
> @@ -16,14 +16,14 @@ outfile="$sdkName.nix"
> [...]
> 
>  parse_line() {
> -    readarray -t -d$'\t' package <<<$2
> +    readarray -t -d$'-' package < <(printf "%s" $2)
>      local pname=${package[0]} version=${package[1]}
> 
>      if [ -d $pname ]; then
>          sha256=$(nix-prefetch-url "https://opensource.apple.com/tarballs/$pname/$pname-$version.tar.gz")

Done. Thanks!
