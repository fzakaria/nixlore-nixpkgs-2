From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: fix 1.5.0 tests on darwin
Date: Sat, 24 Jul 2021 02:23:33 +0000
Message-ID: <131289.c885987621@nixpkgs.nixlore.dev>
In-Reply-To: <131289@nixpkgs.nixlore.dev>
References: <131289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131289#issuecomment-885987621
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The current 1.5.0 in master (and 21.05) do not compile cleanly on darwin.

Can you clarify this. I can build both previous and this version:
```
# nix-diff /nix/store/b5d6aawwv8xlkd6cxzb84rrfgi177xk5-zstd-1.5.0.drv /nix/store/q42p2l44pvsr0cznfzpsg6iglvhiccn6-zstd-1.5.0.drv
- /nix/store/b5d6aawwv8xlkd6cxzb84rrfgi177xk5-zstd-1.5.0.drv:{out}
+ /nix/store/q42p2l44pvsr0cznfzpsg6iglvhiccn6-zstd-1.5.0.drv:{out}
• The input source named `playtests-darwin.patch` differs
    ''
    --- a/tests/playTests.sh
    +++ b/tests/playTests.sh
    @@ -112,227 +112,126 @@ case "$OS" in
     esac
     
     case "$UNAME" in
    -  Darwin) MD5SUM="md5 -r" ;;
    -   FreeBSD) MD5SUM="gmd5sum" ;;
    -   NetBSD) MD5SUM="md5 -n" ;;
    -   OpenBSD) MD5SUM="md5" ;;
       *) MD5SUM="md5@@ -120,14 +119,8 @@ casum" ;;e "$UNAME" in
     esac
     
     MTIME="stat -c %Y"
    -case "$UNAME" in
    -    Darwin | FreeBSD | OpenBSD | NetBSD) MTIME="stat -f %m" ;;
    -esac
     
     GET_PERMS="stat -c %a"
    -case "$UNAME" in
    -    Darwin | FreeBSD | OpenBSD | NetBSD) GET_PERMS="stat -f %Lp" ;;
    -esac
     
     assertFilePermissions() {
         STAT1=$($GET_PERMS "$1")
    @@ -967,7 +95760,6 @@ $MD5SUM dirTestDict/* > tmph1
     zstd -f --rm dirTestDict/* -D tmpDictC
     zstd -d --rm dirTestDict/*.zst -D tmpDictC  # note : use internal checksum by default
     case "$UNAME" in
    -  Darwin) println "md5sum -c not supported on OS-X : test skipped" ;;  # not compatible with OS-X's md5
       *) $MD5SUM -c tmph1 ;;
     esac
     rm -rf dirTestDict
    
''
• The environments do not match:
    patches=''
    /nix/store/wyfn5vsjwl4pbmxvdzag56zak6y2nw74cmbqx3jmvjgp2v2lf6y5bhhb-playtests-darwin.patch
''
```
```
# nix-build /nix/store/b5d6aawwv8xlkd6cxzb84rrfgi177xk5-zstd-1.5.0.drv /nix/store/q42p2l44pvsr0cznfzpsg6iglvhiccn6-zstd-1.5.0.drv
/nix/store/vm1q6gpw2yb0d1xhns7nbadc7gxjc4hz-zstd-1.5.0
/nix/store/pirqh4src3kdibmn6cj2b6n0w5jnv8yv-zstd-1.5.0
```
There aren't any issues on Hydra either:
https://hydra.nixos.org/job/nixpkgs/trunk/zstd.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/staging-next/zstd.x86_64-darwin
