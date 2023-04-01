From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: fix testsuite failure caused by unsupported weak hashes
Date: Sat, 01 Apr 2023 11:52:09 +0000
Message-ID: <224196.rc1155100410@nixpkgs.nixlore.dev>
In-Reply-To: <224196.rc1155100172@nixpkgs.nixlore.dev>
References: <224196@nixpkgs.nixlore.dev> <224196.rc1155100172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224196#discussion_r1155100410
X-GitHub-Login: SFrijters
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

Also, can we be sure that `mkpasswd` is always available (outside of the nix expression / for generic distributions), or should autoconf look for it?
