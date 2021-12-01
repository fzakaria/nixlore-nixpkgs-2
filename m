From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Wed, 01 Dec 2021 04:11:12 +0000
Message-ID: <124556.rc759840552@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc759830992@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc759830992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r759840552
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
> @@ -0,0 +1,260 @@
> [...]
> +    result=${1//$'\\'/$'\\\\'}
> +    result=${result//\"/'\"'}
> +    result=${result//$'\n'/"\n"}
> +    result=${result//$'\r'/"\r"}
> +    printf '%s' "$result"
> +}
> +
> +concat3Fn() {

Seems to work fine on my M1 Pro, FWIW:
```
$ uname -sm
Darwin arm64
$ cat test.c
#include <stdio.h>

int main() {
    char *x;
    int size = asprintf(&x, "%s%s%s", "12", "34", "56");

    printf("size = %d\n", size);
    printf("x    = %s\n", x);
}
$ gcc -o test test.c && ./test
size = 6
x    = 123456
$ file test
test: Mach-O 64-bit executable arm64
```
