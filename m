From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: Don't duplicate values when prefixing/suffixing, add tests
Date: Sun, 04 Jul 2021 11:56:46 +0000
Message-ID: <128503.rc663493031@nixpkgs.nixlore.dev>
In-Reply-To: <128503.rc663340987@nixpkgs.nixlore.dev>
References: <128503@nixpkgs.nixlore.dev> <128503.rc663340987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128503#discussion_r663493031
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

```bash
$ [[ "a:b:b:c:b:d:f" =~ ^((.*):)?"b"(:(.*))?$ ]] && echo "${BASH_REMATCH[2]:+:${BASH_REMATCH[2]}}${BASH_REMATCH[4]:+:${BASH_REMATCH[4]}}"
:a:b:b:c:d:f
```
For whatever reason, this removes the third `b`.
