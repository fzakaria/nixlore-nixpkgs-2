From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Wed, 02 Mar 2022 02:15:32 +0000
Message-ID: <161003.rc817292468@nixpkgs.nixlore.dev>
In-Reply-To: <161003.patch.8a2fdda9381c@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev> <161003.patch.8a2fdda9381c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#discussion_r817292468
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
> @@ -10,31 +10,147 @@ getDesktopParam() {
> [...]
> +        local exactSize=${iconSize}x${iconSize}${scaleSuffix}
> +
> +        local -a validSizes=(
> +            ${exactSize}
> +            $(expr $iconSize + 1)x$(expr $iconSize + 1)${scaleSuffix}
> +            $(expr $iconSize + 2)x$(expr $iconSize + 2)${scaleSuffix}
> +            $(expr $iconSize - 1)x$(expr $iconSize - 1)${scaleSuffix}
> +            $(expr $iconSize - 2)x$(expr $iconSize - 2)${scaleSuffix}

Any reason to prefer `expr` over bash arithmetic expressions here? I don't see many uses of `expr` in the rest of nixpkgs.

```suggestion
            $((iconSize + 1))x$((iconSize + 1))${scaleSuffix}
            $((iconSize + 2))x$((iconSize + 2))${scaleSuffix}
            $((iconSize - 1))x$((iconSize - 1))${scaleSuffix}
            $((iconSize - 2))x$((iconSize - 2))${scaleSuffix}
```
