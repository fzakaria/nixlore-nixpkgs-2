From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Wed, 01 Dec 2021 21:22:34 +0000
Message-ID: <124556.rc760580257@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc759830992@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc759830992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r760580257
X-GitHub-Login: samueldr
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

I assume it's because it needs:

```
       #define _GNU_SOURCE         /* See feature_test_macros(7) */
```

 - https://man7.org/linux/man-pages/man3/asprintf.3.html

The symbol exists, so it links. (yuck...)
