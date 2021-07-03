From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: Don't duplicate values when prefixing/suffixing, add tests
Date: Sat, 03 Jul 2021 09:10:06 +0000
Message-ID: <128503.rc663340987@nixpkgs.nixlore.dev>
In-Reply-To: <128503.patch.c67f885fe4cf@nixpkgs.nixlore.dev>
References: <128503@nixpkgs.nixlore.dev> <128503.patch.c67f885fe4cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128503#discussion_r663340987
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -35,6 +36,61 @@ makeWrapper() {
> [...]
> +    # Write wrapper code which adds `value` to the beginning or end of
> +    # the list variable named by `varName`, depending on the `mode`
> +    # specified.
> +    #
> +    # A value which is already part of the list will not be added
> +    # again. If this is the case and the `suffix` mode is used, the
> +    # list won't be touched at all. The `prefix` mode will however
> +    # move the first matching instance of the value to the beginning

```suggestion
    # move one matching instance of the value to the beginning
```
(Extreme pedantry: the regex does not always pick the first value. I don't claim to know why.)
