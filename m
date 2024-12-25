From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: pass --with-build-sysroot=/
Date: Wed, 25 Dec 2024 21:22:35 +0000
Message-ID: <181943.c2562002536@nixpkgs.nixlore.dev>
In-Reply-To: <181943@nixpkgs.nixlore.dev>
References: <181943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181943#issuecomment-2562002536
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is 2 years too late, but `--with-native-system-header-dir` is burned into the compiler and is difficult to get rid of, so this PR breaks using an alternative `--sysroot` in the final compiler:

```
ignoring nonexistent directory "/nix/store/kzckb70l78jqfrahqh0abws9sq8i4l8p-linaro-libc/nix/store/p7hsyxycnq8azh9pr6p9q3wy3bwib6fr-glibc-2.40-36-dev/include"
```

I could work around the problem with `-nostdinc` and adding all the directories in the wrapper, but this is ugly. Semantically `target_header_dir` should be relative to the sysroot and I think we shouldn't change that.
