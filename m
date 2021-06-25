From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Fri, 25 Jun 2021 20:47:05 +0000
Message-ID: <127736.rc659027886@nixpkgs.nixlore.dev>
In-Reply-To: <127736.patch.b39d47963152@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.patch.b39d47963152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r659027886
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -62,7 +63,8 @@ _callImplicitHook() {
>      local hookName="$2"
>      if declare -F "$hookName" > /dev/null; then
>          "$hookName"
> -    elif type -p "$hookName" > /dev/null; then
> +    elif test -e "$hookName" ; then

this is not the same thing:
```
$ type -p dirname && echo OK || echo FAIL
/run/current-system/sw/bin/dirname
OK
$ test -e dirname && echo OK || echo FAIL
FAIL
```
I'm only looking at the diff so maybe there is an explanation in the git history.
