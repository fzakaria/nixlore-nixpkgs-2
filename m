From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: use command that doesn't exit non-zero
Date: Fri, 23 Jul 2021 08:04:29 +0000
Message-ID: <130592.rc675378076@nixpkgs.nixlore.dev>
In-Reply-To: <130592.rc675294745@nixpkgs.nixlore.dev>
References: <130592@nixpkgs.nixlore.dev> <130592.rc675294745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130592#discussion_r675378076
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -68,7 +68,8 @@ _callImplicitHook() {
>      local hookName="$2"
>      if declare -F "$hookName" > /dev/null; then
>          "$hookName"
> -    elif type -p "$hookName" > /dev/null; then
> +    elif test -e "$hookName"; then

I've switched the base to staging. I think targetting master for faster builds was just confusing to most people.
