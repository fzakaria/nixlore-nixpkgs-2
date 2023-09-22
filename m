From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `i18n.defaultLocale` has a bug with all the variants of English that only have UTF-8 encoding.
Date: Fri, 22 Sep 2023 13:00:53 +0000
Message-ID: <256688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256688
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
"en_IN" works fine while building the configuration, but the locale it sets are:
```console
LANG=en_IN
LC_CTYPE="en_IN"
LC_NUMERIC="en_IN"
LC_TIME="en_IN"
LC_COLLATE="en_IN"
LC_MONETARY="en_IN"
LC_MESSAGES="en_IN"
LC_PAPER="en_IN"
LC_NAME="en_IN"
LC_ADDRESS="en_IN"
LC_TELEPHONE="en_IN"
LC_MEASUREMENT="en_IN"
LC_IDENTIFICATION="en_IN"
LC_ALL=
```
which is incorrect: it should be "en_IN.UTF-8".

However, when "en_IN.UTF-8" is used in `configuration.nix` instead of "en_IN", the build just fails.
```console
...
building
C.UTF-8/UTF-8 \
aa_DJ.UTF-8/UTF-8 \
aa_DJ/ISO-8859-1 \
aa_ER/UTF-8 \
aa_ER@saaho/UTF-8 \
aa_ET/UTF-8 \
af_ZA.UTF-8/UTF-8 \
af_ZA/ISO-8859-1 \
agr_PE/UTF-8 \
ak_GH/UTF-8 \
am_ET/UTF-8 \
an_ES.UTF-8/UTF-8 \
an_ES/ISO-8859-15 \
...
zh_HK/BIG5-HKSCS \
zh_SG.GBK/GBK \
zh_SG.UTF-8/UTF-8 \
zh_SG/GB2312 \
zh_TW.EUC-TW/EUC-TW \
zh_TW.UTF-8/UTF-8 \
zh_TW/BIG5 \
zu_ZA.UTF-8/UTF-8 \
zu_ZA/ISO-8859-1 \
Error: unsupported locales detected:
en_IN.UTF-8/UTF-8 \
You should choose from the list above the error.
...
```
For the time being, I am using "en_IN", while manually overriding these variables to "en_IN.UTF-8". This looks like a glibc error, but since it is really hard to tell why the locale is messed up, and also because I'm not aware of how to file a bug report for glibc, I've created this as an issue, hoping that the maintainers raise this issue in GNU's bug report. But I'd also like to believe that this could be an issue with how the derivation was written.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `i18n.defaultLocale` to "en_IN"
2. Build succeeds, but locale set to "en_IN" instead of "en_IN.UTF-8"
3. Override:
```console
LANG=en_IN
LC_CTYPE="en_IN"
LC_NUMERIC="en_IN"
LC_TIME="en_IN"
LC_COLLATE="en_IN"
LC_MONETARY="en_IN"
LC_MESSAGES="en_IN"
LC_PAPER="en_IN"
LC_NAME="en_IN"
LC_ADDRESS="en_IN"
LC_TELEPHONE="en_IN"
LC_MEASUREMENT="en_IN"
LC_IDENTIFICATION="en_IN"
```
from `en_IN` to `en_IN.UTF-8` in terminal as environment variables and everything works fine.
4. Set `i18n.defaultLocale` to "en_IN.UTF-8"
5. Build fails, pointing that "en_IN.UTF-8" isn't a valid locale

### Expected behavior
`en_IN.UTF-8` should be a valid locale - in which case, this is the fault of glibc, and a bug report should be filed.
`en_IN` should set `en_IN.UTF-8` as the locale, in which case, there is something wrong with the way the derivation is defined.

### Screenshots
\-

### Additional context
\-

### Notify maintainers
@edolstra
@Ma27
@ius 
@minijackson 
@pennae 
@SuperSandro2000 
@gravndal 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.53, NixOS, 23.11 (Tapir), 23.11pre526521.970a59bd19ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(ashvith): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256688
