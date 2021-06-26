From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Sat, 26 Jun 2021 03:51:46 +0000
Message-ID: <127736.rc659114113@nixpkgs.nixlore.dev>
In-Reply-To: <127736.rc659027886@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.rc659027886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r659114113
X-GitHub-Login: happysalada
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

no you're right. I only thought about a file case. 
My problem was that type -p return a non-zero exit code on failure.
The reason I thought about a file only is that inside the conditional is a source. You can't source a dir right?
