From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: fix testsuite failure caused by unsupported weak hashes
Date: Sat, 01 Apr 2023 13:10:17 +0000
Message-ID: <224196.rc1155109302@nixpkgs.nixlore.dev>
In-Reply-To: <224196.rc1155100172@nixpkgs.nixlore.dev>
References: <224196@nixpkgs.nixlore.dev> <224196.rc1155100172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224196#discussion_r1155109302
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mailutils/don-t-use-descrypt-password-in-the-test-suite.patch b/pkgs/tools/networking/mailutils/don-t-use-descrypt-password-in-the-test-suite.patch
> @@ -0,0 +1,59 @@
> [...]
> +index 930861d8a..3b67844d2 100644
> +--- a/pop3d/testsuite/lib/pop3d.exp
> ++++ b/pop3d/testsuite/lib/pop3d.exp
> +@@ -26,6 +26,7 @@ if ![mu_check_capability ENABLE_VIRTUAL_DOMAINS] {
> + }
> +
> + set POP3D_ETC_DIR "$MU_DATA_DIR/etc"
> ++set MU_PASSWD_HASH [exec mkpasswd --method=yescrypt guessme]

As for the autoconf - I'm not sure. If `mkpasswd` is not found, the testsuite fails with a reasonable error message. If we add something like this to `configure.ac`:
```autoconf
AC_PATH_PROG([MKPASSWD], [mkpasswd])
if test -z "$MKPASSWD"; then
  AC_MSG_WARN([mkpasswd not found - the testsuite may fail])
fi
```
I guess most people will ignore it. And it makes little sense to turn it to `AC_MSG_ERROR`, because `mkpasswd` is only needed for tests, which people don't need to run.
