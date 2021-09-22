From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchelfHook: improve arch/ABI compatibility, fix packages that use stdenvNoCC
Date: Wed, 22 Sep 2021 19:40:49 +0000
Message-ID: <137886.rc714254394@nixpkgs.nixlore.dev>
In-Reply-To: <137886.rc714249296@nixpkgs.nixlore.dev>
References: <137886@nixpkgs.nixlore.dev> <137886.rc714249296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137886#discussion_r714254394
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -187,14 +248,21 @@ autoPatchelfFile() {
> [...]
> +        if [[ "$dep" == /* ]]; then
> +            # This is an absolute path. If it exists, just use it. Otherwise,
> +            # we probably want this to produce an error when checked (because
> +            # just updating the rpath won't satisfy it).
> +            if [ -f "$dep" ]; then
> +                continue
> +            fi
> +        elif [ -f "$libcLib/$dep" ]; then

I prefer to always use `[[` myself when I'm guaranteed to have a bash shell, but I was trying to match the existing style of the file which seemed to only use `[[` when it was required and `[` otherwise. Maybe I was reading too much into it though. :-)

Since this was already merged, would you like me to open another PR for some of these stylistic fixes?
