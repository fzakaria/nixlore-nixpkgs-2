From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.22.4 -> 1.23.0
Date: Mon, 10 Jul 2023 22:31:11 +0000
Message-ID: <241870.c1629818306@nixpkgs.nixlore.dev>
In-Reply-To: <241870@nixpkgs.nixlore.dev>
References: <241870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241870#issuecomment-1629818306
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great find @reckenrode, I went ahead and locally removed the `!stdenv.hostPlatform.isDarwin` on `doCheck` as to see what issues arise. At first glance the line-breaking warnings seem to *not* appear, yet several test failures around recoding UTF-8 from/to ISO-8859-1.

Darwin man-db test failures
```
  =============================================
     man-db 2.11.2: src/tests/test-suite.log
  =============================================

  # TOTAL: 31
  # PASS:  25
  # SKIP:  0
  # XFAIL: 0
  # FAIL:  6
  # XPASS: 0
  # ERROR: 0

  .. contents:: :depth: 2

  FAIL: man-recode-in-place
  =========================

    PASS: --in-place with no coding tag
    PASS: --in-place with gzip and coding tag matching target encoding
  --- /private/tmp/nix-build-man-db-2.11.2.drv-0/tmp.dG45SzWeIk/c.1.exp   2023-07-10 22:23:56.935370087 +0000
  +++ /private/tmp/nix-build-man-db-2.11.2.drv-0/tmp.dG45SzWeIk/c.1       2023-07-10 22:23:58.098508039 +0000
  @@ -1,3 +1,3 @@
  -'\" -*- coding: UTF-8
  +'\" -*- coding: ISO-8859-1
   .SH NAME
  -b \- é
  +b \- <E9>
    FAIL: --in-place with gzip and coding tag not matching target encoding
    PASS: --in-place removes compressed input files
  FAIL man-recode-in-place (exit status: 1)

  FAIL: man-recode-suffix
  =======================

    PASS: --suffix with no coding tag
    PASS: --suffix with gzip and coding tag matching target encoding
  --- /private/tmp/nix-build-man-db-2.11.2.drv-0/tmp.KZ9hPSpTxQ/c.1.exp   2023-07-10 22:23:56.935370170 +0000
  +++ /private/tmp/nix-build-man-db-2.11.2.drv-0/tmp.KZ9hPSpTxQ/c.1.out   2023-07-10 22:23:58.098563582 +0000
  @@ -1,3 +1,3 @@
  -'\" -*- coding: UTF-8
  +'\" -*- coding: ISO-8859-1
   .SH NAME
  -b \- é
  +b \- <E9>
    FAIL: --suffix with gzip and coding tag not matching target encoding
  FAIL man-recode-suffix (exit status: 1)

  FAIL: manconv-coding-tags
  =========================

  --- /private/tmp/nix-build-man-db-2.11.2.drv-0/tmp.Dbab2RlUzJ/1.exp     2023-07-10 22:23:57.362385092 +0000
  +++ /private/tmp/nix-build-man-db-2.11.2.drv-0/tmp.Dbab2RlUzJ/1.out     2023-07-10 22:23:58.280514136 +0000
  @@ -1,2 +1,2 @@
  -'\" -*- coding: UTF-8
  -á
  +'\" -*- coding: ISO-8859-1
  +<E1>
    FAIL: simple coding tag
  --- /private/tmp/nix-build-man-db-2.11.2.drv-0/tmp.Dbab2RlUzJ/2.exp     2023-07-10 22:23:58.298024486 +0000
  +++ /private/tmp/nix-build-man-db-2.11.2.drv-0/tmp.Dbab2RlUzJ/2.out     2023-07-10 22:23:58.421205658 +0000
  @@ -1,2 +1,2 @@
  -'\" -*- mode: troff; coding: UTF-8 -*-
  -á
  +'\" -*- mode: troff; coding: ISO-8859-1 -*-
  +<E1>
    FAIL: mode and coding tags
  --- /private/tmp/nix-build-man-db-2.11.2.drv-0/tmp.Dbab2RlUzJ/3.exp     2023-07-10 22:23:58.438768676 +0000
  +++ /private/tmp/nix-build-man-db-2.11.2.drv-0/tmp.Dbab2RlUzJ/3.out     2023-07-10 22:23:58.546394855 +0000
  @@ -1,2 +1,2 @@
  -'\" -*- mode: troff; coding: UTF-8 -*-
  -á
  +'\" -*- mode: troff; coding: ISO-LATIN-1 -*-
  +<E1>
    FAIL: iso-latin-1 coding alias
    PASS: preprocessor comment but no coding tag
    PASS: coding tag matches target encoding
  FAIL manconv-coding-tags (exit status: 1)

  FAIL: manconv-guess-from-encoding
  =================================

  --- /private/tmp/nix-build-man-db-2.11.2.drv-0/tmp.vEfMCT9yR3/coding-tag.7.exp  2023-07-10 22:23:57.408382226 +0000
  +++ /private/tmp/nix-build-man-db-2.11.2.drv-0/tmp.vEfMCT9yR3/coding-tag.7.out  2023-07-10 22:23:58.280520011 +0000
  @@ -1,5 +1,5 @@
   .TH coding-tag 7
   .SH NAME
  -coding-tag \- é
  +coding-tag \- <E9>
   .SH DESCRIPTION
   test
    FAIL: recode from encoding guessed from directory name
  ./manconv-guess-from-encoding: line 31: zcat: command not found
  --- /private/tmp/nix-build-man-db-2.11.2.drv-0/tmp.vEfMCT9yR3/lang-dir.7.exp    2023-07-10 22:23:58.372104567 +0000
  +++ /private/tmp/nix-build-man-db-2.11.2.drv-0/tmp.vEfMCT9yR3/lang-dir.7.out    2023-07-10 22:23:58.500125092 +0000
  @@ -1 +1,6 @@
  -'\" -*- coding: UTF-8 -*-
  +'\" -*- coding: ISO-8859-1 -*-
  +.TH lang-dir 7
  +.SH NAME
  +lang-dir \- <E9>
  +.SH DESCRIPTION
  +test
    FAIL: recode from encoding guessed from directory name
  FAIL manconv-guess-from-encoding (exit status: 1)

  FAIL: manconv-incomplete-char-at-eof
  ====================================

    FAIL: incomplete character at EOF
  FAIL manconv-incomplete-char-at-eof (exit status: 1)

  FAIL: manconv-odd-combinations
  ==============================

  --- /private/tmp/nix-build-man-db-2.11.2.drv-0/tmp.ABhG8ulUCp/1.exp     2023-07-10 22:23:57.460950112 +0000
  +++ /private/tmp/nix-build-man-db-2.11.2.drv-0/tmp.ABhG8ulUCp/1.out     2023-07-10 22:23:58.281112227 +0000
  @@ -1 +1 @@
  - ¡¢£¤¥¦§¨©ª«¬­®¯°±²³´µ¶·¸¹º»¼½¾¿ÀÁÂÃÄÅÆÇÈÉÊËÌÍÎÏÐÑÒÓÔÕÖ×ØÙÚÛÜÝÞßàáâãäåæçèéêëìíîïðñòóôõö÷øùúûüýþÿ
  +<A0><A1><A2><A3><A4><A5><A6><A7><A8><A9><AA><AB><AC><AD><AE><AF><B0><B1><B2><B3><B4><B5><B6><B7><B8><B9><BA><BB><BC><BD><BE><BF><C0><C1><C2><C3><C4><C5><C6><C7><C8><C9><CA><CB><CC><CD><CE><CF><D0><D1><D2><D3><D4><D5><D6><D7><D8><D9><DA><DB><DC><DD><DE><DF><E0><E1><E2><E3><E  <E4><E5><E6><E7><E8><E9><EA><EB><EC><ED><EE><EF><F0><F1><F2><F3><F4><F5><F6><F7><F8><F9><FA><FB><FC><FD><FE><FF>
    FAIL: -f UTF-8:ISO-8859-1 -t UTF-8 on ISO-8859-1 input
  --- /private/tmp/nix-build-man-db-2.11.2.drv-0/tmp.ABhG8ulUCp/1-latin2.exp      2023-07-10 22:23:58.302727214 +0000
  +++ /private/tmp/nix-build-man-db-2.11.2.drv-0/tmp.ABhG8ulUCp/1-latin2.out      2023-07-10 22:23:58.399791340 +0000
  @@ -1 +1 @@
  - Ą˘Ł¤ĽŚ§¨ŠŞŤŹ­ŽŻ°ą˛ł´ľśˇ¸šşťź˝žżŔÁÂĂÄĹĆÇČÉĘËĚÍÎĎĐŃŇÓÔŐÖ×ŘŮÚŰÜÝŢßŕáâăäĺćçčéęëěíîďđńňóôőö÷řůúűüýţ˙
  +<A0><A1><A2><A3><A4><A5><A6><A7><A8><A9><AA><AB><AC><AD><AE><AF><B0><B1><B2><B3><B4><B5><B6><B7><B8><B9><BA><BB><BC><BD><BE><BF><C0><C1><C2><C3><C4><C5><C6><C7><C8><C9><CA><CB><CC><CD><CE><CF><D0><D1><D2><D3><D4><D5><D6><D7><D8><D9><DA><DB><DC><DD><DE><DF><E0><E1><E2><E3><E  <E4><E5><E6><E7><E8><E9><EA><EB><EC><ED><EE><EF><F0><F1><F2><F3><F4><F5><F6><F7><F8><F9><FA><FB><FC><FD><FE><FF>
    FAIL: -f UTF-8:ISO-8859-2 -t UTF-8 on ISO-8859-2 input
  --- /private/tmp/nix-build-man-db-2.11.2.drv-0/tmp.ABhG8ulUCp/2.exp     2023-07-10 22:23:58.420780611 +0000
  +++ /private/tmp/nix-build-man-db-2.11.2.drv-0/tmp.ABhG8ulUCp/2.out     2023-07-10 22:23:58.517127936 +0000
  @@ -1,2 +1,2 @@
  -Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б  ─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░  Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─  ░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б  ─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░  Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─  ░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б  ─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░  Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─  ░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б  ─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б─░Б
  -Б─░
  +‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐  ‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐  ‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐  ‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐‐<E2>
  +‐
    FAIL: -f UTF-8:KOI8-R -t UTF-8 on KOI8-R input with UTF-8 prefix
    PASS: -f UTF-8:ISO-8859-1 -t UTF-8 preserves UTF-8 input
  --- /private/tmp/nix-build-man-db-2.11.2.drv-0/tmp.ABhG8ulUCp/4.exp     2023-07-10 22:23:58.682304732 +0000
  +++ /private/tmp/nix-build-man-db-2.11.2.drv-0/tmp.ABhG8ulUCp/4.out     2023-07-10 22:23:58.778913519 +0000
  @@ -1 +1 @@
  -<B9><B3>
  +š·ł
    FAIL: recognises input encoding and omits invalid output character
  --- /private/tmp/nix-build-man-db-2.11.2.drv-0/tmp.ABhG8ulUCp/5.exp     2023-07-10 22:23:58.804019343 +0000
  +++ /private/tmp/nix-build-man-db-2.11.2.drv-0/tmp.ABhG8ulUCp/5.out     2023-07-10 22:23:58.889803824 +0000
  @@ -1,3 +1,3 @@
  -'\" -*- coding: UTF-8
  -REGISTERED SIGN:
  +'\" -*- coding: ISO-8859-7
  +REGISTERED SIGN: <AE>
   trailing data
    FAIL: copes with invalid input characters
  FAIL manconv-odd-combinations (exit status: 1)
```
