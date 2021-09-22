From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchelfHook: improve arch/ABI compatibility, fix packages that use stdenvNoCC
Date: Wed, 22 Sep 2021 19:57:57 +0000
Message-ID: <137886.rc714265612@nixpkgs.nixlore.dev>
In-Reply-To: <137886.rc714249296@nixpkgs.nixlore.dev>
References: <137886@nixpkgs.nixlore.dev> <137886.rc714249296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137886#discussion_r714265612
X-GitHub-Login: SuperSandro2000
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

NixOS's stdenv is guaranteed to use bash. I wouldn't worry personally about portability at all. You can keep it like it is for now but in the future I think it would be better to either fully use [ or [[ and not mix and match them.
