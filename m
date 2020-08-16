From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Purity checking should accept $TMP and not just /tmp
Date: Sun, 16 Aug 2020 02:59:22 +0000
Message-ID: <93560.rc471057709@nixpkgs.nixlore.dev>
In-Reply-To: <93560.patch.1465e2ac1680@nixpkgs.nixlore.dev>
References: <93560@nixpkgs.nixlore.dev> <93560.patch.1465e2ac1680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93560#discussion_r471057709
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/wrapper-common/utils.bash b/pkgs/build-support/wrapper-common/utils.bash
> @@ -69,9 +69,9 @@ badPath() {
> [...]
>      test \
>          "$p" != "/dev/null" -a \
> -        "${p:0:${#NIX_STORE}}" != "$NIX_STORE" -a \
> -        "${p:0:4}" != "/tmp" -a \
> -        "${p:0:${#NIX_BUILD_TOP}}" != "$NIX_BUILD_TOP"
> +        "${p#${NIX_STORE}}" = "$p" -a \
> +        "${p#${TMP:-/tmp}}" = "$p" -a \
> +        "${p#${NIX_BUILD_TOP}}" = "$p"

This looks alright but feels harder to reason about. Compare:

* beginning of `p` is not `x`
* `p` with `x` removed from the start (if there) is still `p`

Also had to consult https://guide.bash.academy/expansions/?=Parameter_Expansion#h2.2.2 for the latter.
