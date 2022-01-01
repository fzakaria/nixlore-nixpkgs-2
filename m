From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfido2: split outputs & remove static archive
Date: Sat, 01 Jan 2022 17:16:27 +0000
Message-ID: <152743.c1003587947@nixpkgs.nixlore.dev>
In-Reply-To: <152743@nixpkgs.nixlore.dev>
References: <152743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152743#issuecomment-1003587947
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I've tested this cherry-picked back to master (along with the 1.9.0 bump) so this may not be valid, but I'm still getting a static lib in my output:

```
$ ls -la /nix/store/50f5957jrm3v118rx27g121xxz26xasw-libfido2-1.9.0-lib/lib/
total 720
dr-xr-xr-x 2 root root   4096 Jan  1  1970 .
dr-xr-xr-x 3 root root   4096 Jan  1  1970 ..
-r--r--r-- 1 root root 469220 Jan  1  1970 libfido2.a
lrwxrwxrwx 1 root root     13 Jan  1  1970 libfido2.so -> libfido2.so.1
lrwxrwxrwx 1 root root     17 Jan  1  1970 libfido2.so.1 -> libfido2.so.1.9.0
-r-xr-xr-x 1 root root 257648 Jan  1  1970 libfido2.so.1.9.0
```
