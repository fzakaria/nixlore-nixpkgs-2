From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: use command that doesn't exit non-zero
Date: Wed, 28 Jul 2021 03:35:28 +0000
Message-ID: <130592.rc677947753@nixpkgs.nixlore.dev>
In-Reply-To: <130592.rc677573501@nixpkgs.nixlore.dev>
References: <130592@nixpkgs.nixlore.dev> <130592.rc677573501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130592#discussion_r677947753
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -68,9 +68,10 @@ _callImplicitHook() {
>      local hookName="$2"
>      if declare -F "$hookName" > /dev/null; then
>          "$hookName"
> -    elif type -p "$hookName" > /dev/null; then

Thank you for the feeback!
I think you're right here and that change is a mistake.
I'm going to do one more test, but it seems weird to me that the original code is generating an error. From what I understood, in bash, if a command is in an `if` statement then the errexit should be ignored.
Perhaps the strict_all flag of osh is removing that behavior.
I'll test again and will ask andrew if that is the case.
