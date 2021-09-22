From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchelfHook: improve arch/ABI compatibility, fix packages that use stdenvNoCC
Date: Wed, 22 Sep 2021 20:16:48 +0000
Message-ID: <137886.rc714278142@nixpkgs.nixlore.dev>
In-Reply-To: <137886.rc714249296@nixpkgs.nixlore.dev>
References: <137886@nixpkgs.nixlore.dev> <137886.rc714249296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137886#discussion_r714278142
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

That makes sense, thanks for the clarification.

I do want to introduce one more change to this script, which is to bring back #66620 (or #51588) so that packages that need `stdenv_32bit` will work on 64-bit. So when I get around to that I'll include these suggestions as well. Thanks again!
