From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail.wrappedBinaries has no effect
Date: Fri, 31 Dec 2021 23:55:50 +0000
Message-ID: <152852.c1003467484@nixpkgs.nixlore.dev>
In-Reply-To: <152852@nixpkgs.nixlore.dev>
References: <152852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152852#issuecomment-1003467484
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ cat $(which thunderbird)
#! /nix/store/v1d8l3zqnia3hccqd0701szhlx22g54z-bash-5.1-p8/bin/bash -e
export LD_LIBRARY_PATH='/nix/store/8s9kjhmsyqzsja20bh2z9nmnxjd81zzd-gpgme-1.16.0/lib'${LD_LIBRARY_PATH:+':'}$LD_LIBRARY_PATH
export PATH='/nix/store/k2pfqhw31c3hr04riiz6as01xcqfs749-gnupg-2.2.27/bin'${PATH:+':'}$PATH
exec -a "$0" "/nix/store/g7ba417hyd0cqkdy8w2dg7p1b9hki593-thunderbird-91.4.0/bin/.thunderbird-wrapped_"  "$@"
```
```console
$ readlink -f $(which thunderbird)
/nix/store/g7ba417hyd0cqkdy8w2dg7p1b9hki593-thunderbird-91.4.0/bin/thunderbird
```

Explicitly invoking `firejail thunderbird` behaves as expected (thunderbird is run in a firejail sandbox).
