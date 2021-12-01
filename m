From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Wed, 01 Dec 2021 21:15:16 +0000
Message-ID: <124556.rc760575812@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc759830992@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc759830992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r760575812
X-GitHub-Login: bergkvist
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

I'm getting this warning on Manjaro Linux (x86_64), although it seems to work:
```
test.c: In function 'main':
test.c:5:16: warning: implicit declaration of function 'asprintf'; did you mean 'vsprintf'? [-Wimplicit-function-declaration]
    5 |     int size = asprintf(&x, "%s%s%s", "12", "34", "56");
      |                ^~~~~~~~
      |                vsprintf
size = 6
x    = 123456
```
