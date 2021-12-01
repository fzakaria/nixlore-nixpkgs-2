From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Wed, 01 Dec 2021 21:51:24 +0000
Message-ID: <124556.rc760598033@nixpkgs.nixlore.dev>
In-Reply-To: <124556.patch.d5e028a441dd@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.patch.d5e028a441dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r760598033
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
> @@ -133,6 +137,8 @@ makeCWrapper() {
>      printf '%s\n' "#include <stdlib.h>"
>      [ -z "$uses_concat3" ] || printf '%s\n' "#include <string.h>"
>      [ -z "$uses_assert" ]  || printf '%s\n' "#include <assert.h>"
> +    [ -z "$uses_assert_success" ] || printf '%s\n' "#include <stdio.h>"
> +    [ -z "$uses_assert_success" ] || printf '\n%s\n' "#define assert_success(e) do { if ((e) < 0) { perror(#e); exit(1); } } while (0)"

as @samueldr noted, `abort()` would be better here than `exit(1)`
