From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duply: fix ftp usage
Date: Fri, 04 Nov 2022 15:26:30 +0000
Message-ID: <199525.c1303762245@nixpkgs.nixlore.dev>
In-Reply-To: <199525@nixpkgs.nixlore.dev>
References: <199525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199525#issuecomment-1303762245
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor @symphorien Thank you both for your quick help and effort!

Good news and bad news:

It progressed further than usual, pointing out errors in my exclude file for duply, which it didn't do before.

However, after fixing them, i still get the following error:

```
[nix-shell:~/nixpkgs]$ result/bin/duply manitu backup
Start .duply-wrapped v2.4, time is 2022-11-04 16:23:34.
Using profile '/home/sperber/.duply/manitu'.
/nix/store/zrsyvk474g0fzj33azdr3x2jkrlnn7ma-duply-2.4/bin/.duply-wrapped: line 623: WARNING:: command not found
Using installed duplicity version 0.8.23, /nix/store/zrsyvk474g0fzj33azdr3x2jkrlnn7ma-duply-2.4/bin/.duply-wrapped: line 617: warning:: command not found ( Could not parse the python interpreter used from duplicity (/nix/store/wbiy13977y9dr9xrvy3i1xxl2hvmlfib-duplicity-0.8.23/bin/duplicity). Result was ' /nix/store/y0g1mvsr6vygr61f9znljik9kl0x0inc-bash-5.1-p16/bin/bash -e'.), gpg 2.3.7 (Home: /home/sperber/.gnupg), awk 'GNU Awk 5.1.1, API: 3.1', grep 'grep (GNU grep) 3.7', bash '5.1.16(1)-release (x86_64-pc-linux-gnu)'.
Signing disabled. No GPG_KEY entries in config.
Checking TEMP_DIR '/tmp' is a folder and writable (OK)
Test - Encryption with passphrase (OK)
Test - Decryption with passphrase (OK)
Test - Compare (OK)
Cleanup - Delete '/tmp/.52089.1667575415_*'(OK)

--- Start running command PRE at 2022-11-04 16:23:35.553 ---
Skipping n/a script '/home/sperber/.duply/manitu/pre'.
--- Finished state OK at 2022-11-04 16:23:35.574 - Runtime 00:00:00.020 ---

--- Start running command BKP at 2022-11-04 16:23:35.682 ---
LFTP version is 4.9.2
Reading globbing filelist /home/sperber/.duply/manitu/exclude
Attempt of list Nr. 1 failed. BackendException: Error running 'lftp -c "source /tmp/duplicity-dqcs0npl-tempdir/mkstemp-l82walek-1; ( cd /PC/ && ls ) || ( mkdir -p /PC/ && cd /PC/ && ls )"': returned 1, with output:

cd: Fatal error: gnutls_handshake: An unexpected TLS packet was received.
mkdir: Fatal error: gnutls_handshake: An unexpected TLS packet was received.
Attempt of list Nr. 2 failed. BackendException: Error running 'lftp -c "source /tmp/duplicity-dqcs0npl-tempdir/mkstemp-l82walek-1; ( cd /PC/ && ls ) || ( mkdir -p /PC/ && cd /PC/ && ls )"': returned 1, with output:

cd: Fatal error: gnutls_handshake: An unexpected TLS packet was received.
mkdir: Fatal error: gnutls_handshake: An unexpected TLS packet was received.
Attempt of list Nr. 3 failed. BackendException: Error running 'lftp -c "source /tmp/duplicity-dqcs0npl-tempdir/mkstemp-l82walek-1; ( cd /PC/ && ls ) || ( mkdir -p /PC/ && cd /PC/ && ls )"': returned 1, with output:

cd: Fatal error: gnutls_handshake: An unexpected TLS packet was received.
mkdir: Fatal error: gnutls_handshake: An unexpected TLS packet was received.
Attempt of list Nr. 4 failed. BackendException: Error running 'lftp -c "source /tmp/duplicity-dqcs0npl-tempdir/mkstemp-l82walek-1; ( cd /PC/ && ls ) || ( mkdir -p /PC/ && cd /PC/ && ls )"': returned 1, with output:

cd: Fatal error: gnutls_handshake: An unexpected TLS packet was received.
mkdir: Fatal error: gnutls_handshake: An unexpected TLS packet was received.


Giving up after 5 attempts. BackendException: Error running 'lftp -c "source /tmp/duplicity-dqcs0npl-tempdir/mkstemp-l82walek-1; ( cd /PC/ && ls ) || ( mkdir -p /PC/ && cd /PC/ && ls )"': returned 1, with output:

cd: Fatal error: gnutls_handshake: An unexpected TLS packet was received.
mkdir: Fatal error: gnutls_handshake: An unexpected TLS packet was received.


2022-11-04 16:25:37.803 Task 'BKP' failed with exit code '50'.
--- Finished state FAILED 'code 50' at 2022-11-04 16:25:37.803 - Runtime 00:02:02.121 ---

--- Start running command POST at 2022-11-04 16:25:37.876 ---
Skipping n/a script '/home/sperber/.duply/manitu/post'.
--- Finished state OK at 2022-11-04 16:25:37.932 - Runtime 00:00:00.055 ---
```
