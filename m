From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoPatchelfHook: fix bug introduced by #101142
Date: Mon, 14 Dec 2020 17:48:14 +0000
Message-ID: <106830.rc542582492@nixpkgs.nixlore.dev>
In-Reply-To: <106830.patch.e815bf181117@nixpkgs.nixlore.dev>
References: <106830@nixpkgs.nixlore.dev> <106830.patch.e815bf181117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106830#discussion_r542582492
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -133,7 +139,7 @@ autoPatchelfFile() {
>      missing="$(
>          ldd "$toPatch" 2> /dev/null | \
>              sed -n -e 's/^[\t ]*\([^ ]\+\) => not found.*/\1/p'
> -    )"
> +    )" || return 0

Maybe a comment here on why ldd should fail?
