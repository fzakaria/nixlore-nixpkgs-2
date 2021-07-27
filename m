From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: use command that doesn't exit non-zero
Date: Tue, 27 Jul 2021 15:39:36 +0000
Message-ID: <130592.rc677573501@nixpkgs.nixlore.dev>
In-Reply-To: <130592.patch.090b1623eb00@nixpkgs.nixlore.dev>
References: <130592@nixpkgs.nixlore.dev> <130592.patch.090b1623eb00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130592#discussion_r677573501
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -68,9 +68,10 @@ _callImplicitHook() {
>      local hookName="$2"
>      if declare -F "$hookName" > /dev/null; then
>          "$hookName"
> -    elif type -p "$hookName" > /dev/null; then

This is not semantically equivalent.

* `type -p` looks up the PATH for a program called "$hookName". If it exists, it outputs its location and exits with 0. Otherwise it exits with 1.
* `test -e` checks if a file located at "$hookName" exists. If it does, it exits with 0. Otherwise it exits with 1.
