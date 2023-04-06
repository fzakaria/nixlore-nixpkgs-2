From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: improve reproducibility
Date: Thu, 06 Apr 2023 17:09:43 +0000
Message-ID: <224855.rc1160057364@nixpkgs.nixlore.dev>
In-Reply-To: <224855.rc1158972731@nixpkgs.nixlore.dev>
References: <224855@nixpkgs.nixlore.dev> <224855.rc1158972731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224855#discussion_r1160057364
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -241,6 +241,10 @@ in (buildEnv {
>      then
>        faketime $(date --utc -d@$SOURCE_DATE_EPOCH --iso-8601=seconds) luahbtex --output-directory="$TEXMFSYSVAR"/web2c/luahbtex -ini -jobname=lualatex -progname=lualatex lualatex.ini
>      fi
> +    if [[ -f "$TEXMFSYSVAR"/web2c/luatex/dvilualatex.fmt ]]

Interesting. I think what we want is `TZ= faketime -f '@1980-01-01 00:00:00' fmtutil`:
```
[nix-shell:~]$ TZ= faketime -f '@1980-01-01 01:00:00' sh -c 'date; sleep 5; date'
Tue Jan  1 01:00:00 UTC 1980
Tue Jan  1 01:00:00 UTC 1980
```
whereas
```
[nix-shell:~]$ FAKETIME_DONT_RESET=1 TZ= faketime -f '@1980-01-01 01:00:00' sh -c 'date; sleep 5; date'
Tue Jan  1 01:00:00 UTC 1980
Tue Jan  1 01:00:05 UTC 1980
```
I understand `-f` is "advanced format" and `@` means "not frozen", so this should offer the best compromise: restart the clock of each process but not freeze it completely. We could hack it further with `faketime -f '@1980... x0.01` to slow down the clock. Just to be on the safe side.

Not sure if `TZ` is required, I would assume stdenv already sets it.

PS: it looks like the lua caches are trivial to patch, on the other hand. In a different PR though.
