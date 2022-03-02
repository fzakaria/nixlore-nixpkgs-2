From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Wed, 02 Mar 2022 02:17:03 +0000
Message-ID: <161003.rc817293039@nixpkgs.nixlore.dev>
In-Reply-To: <161003.patch.8a2fdda9381c@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev> <161003.patch.8a2fdda9381c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#discussion_r817293039
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
> @@ -10,31 +10,147 @@ getDesktopParam() {
> [...]
> +    function resizeIcon() {
> +        local -r in=$1
> +        local -r out=$2
> +        local -r iconSize=$3
> +        local -r scale=$4
> +
> +        local density=$(expr 72 \* $scale)x$(expr 72 \* $scale)
> +        local dim=$(expr $iconSize \* $scale)

```suggestion
        local dim=$((iconSize * scale))
```
