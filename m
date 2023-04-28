From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapBintoolsWith: support LINK.EXE-style args in purity checks
Date: Fri, 28 Apr 2023 23:54:17 +0000
Message-ID: <228820.rc1180886571@nixpkgs.nixlore.dev>
In-Reply-To: <228820.patch.194ddeefd533@nixpkgs.nixlore.dev>
References: <228820@nixpkgs.nixlore.dev> <228820.patch.194ddeefd533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228820#discussion_r1180886571
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
> @@ -44,6 +44,8 @@ if [[ "${NIX_ENFORCE_PURITY:-}" = 1 && -n "${NIX_STORE:-}"
>          p2=${params[n+1]:-} # handle `p` being last one
>          if [ "${p:0:3}" = -L/ ] && badPath "${p:2}"; then
>              skip "${p:2}"
> +        elif [ "${p:0:10}" = /LIBPATH:/ ] && badPath "${p:9}"; then
> +            skip "${p:9}"

Actually, we should reject these, rather than skipping them, for consistency.
