From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: fix generate-sdk-packages.sh
Date: Fri, 23 Dec 2022 14:47:59 +0000
Message-ID: <205226.rc1056396885@nixpkgs.nixlore.dev>
In-Reply-To: <205226.patch.9957ee5fd689@nixpkgs.nixlore.dev>
References: <205226@nixpkgs.nixlore.dev> <205226.patch.9957ee5fd689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205226#discussion_r1056396885
X-GitHub-Login: toonn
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

```suggestion
        sha256=$(nix-prefetch-url "https://github.com/apple-oss-distributions/$pname/archive/refs/tags/$pname-$version.tar.gz")
```
