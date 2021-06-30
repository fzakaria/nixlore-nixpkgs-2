From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 30 Jun 2021 04:12:35 +0000
Message-ID: <127736.rc661116598@nixpkgs.nixlore.dev>
In-Reply-To: <127736.rc661055444@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.rc661055444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r661116598
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -843,9 +863,12 @@ _defaultUnpack() {
> [...]
>  unpackFile() {
> +    local status
>      curSrc="$1"
>      header "unpacking source archive $curSrc" 3
> -    if ! runOneHook unpackCmd "$curSrc"; then
> +    runOneHook unpackCmd "$curSrc"
> +    status=$?
> +    if (( status != 0)); then

So the problem here is that the conditional is a little complicated, osh doesn't like it.
I thought we would just run the command and check the status in a separate conditional.
