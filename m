From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Fri, 01 Oct 2021 17:07:39 +0000
Message-ID: <124556.rc720409055@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc719491065@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc719491065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r720409055
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
> @@ -0,0 +1,198 @@
> [...]
> +    printf "%s\n" '    int zn = strlen(z);'
> +    printf "%s\n" '    char *res = malloc(sizeof(*res)*(xn + yn + zn + 1));'
> +    printf "%s\n" '    for (int i = 0; i < xn; ++i) res[i] = x[i];'
> +    printf "%s\n" '    for (int i = 0; i < yn; ++i) res[xn+i] = y[i];'
> +    printf "%s\n" '    for (int i = 0; i < zn; ++i) res[xn+yn+i] = z[i];'
> +    printf "%s\n" "    res[xn+yn+zn] = '\0';"
> +    printf "%s\n" '    return res;'
> +    printf "%s\n" '}'

The reason I've been using printf over echo is that it is supposedly more standardized/more portable (https://unix.stackexchange.com/questions/65803/why-is-printf-better-than-echo/65819#65819)

That said, the edge cases where this is an issue might not apply/make a difference here.

I've switched to using a multiline string instead of multiple printf-lines as you suggested
