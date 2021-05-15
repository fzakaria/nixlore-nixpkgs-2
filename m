From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bionic: use fetchzip for everything
Date: Sat, 15 May 2021 17:45:38 +0000
Message-ID: <123010.c841699708@nixpkgs.nixlore.dev>
In-Reply-To: <123010@nixpkgs.nixlore.dev>
References: <123010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123010#issuecomment-841699708
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like there is indeed a case collision
```
# ls /nix/store/pq5jz0zr6dvhq9c14nwn0mpjy32b38vk-source/libc/versioner-dependencies/common/kernel_uapi/linux/netfilter/xt_[cC][oO][nN][nN][mM][aA][rR][kK]*
/nix/store/pq5jz0zr6dvhq9c14nwn0mpjy32b38vk-source/libc/versioner-dependencies/common/kernel_uapi/linux/netfilter/xt_CONNMARK.h
/nix/store/pq5jz0zr6dvhq9c14nwn0mpjy32b38vk-source/libc/versioner-dependencies/common/kernel_uapi/linux/netfilter/xt_connmark.h~nix~case~hack~1
# ls /nix/store/26axwvyslbxd4jvx7x4iyn1p2rm5q6gq-source/libc/versioner-dependencies/common/kernel_uapi/linux/netfilter/xt_[cC][oO][nN][nN][mM][aA][rR][kK]*
/nix/store/26axwvyslbxd4jvx7x4iyn1p2rm5q6gq-source/libc/versioner-dependencies/common/kernel_uapi/linux/netfilter/xt_connmark.h
```
The `~nix~case~hack~` comes from https://github.com/NixOS/nix/blob/7c90552879da4d1df99b50c85e94201981e60123/src/libutil/archive.cc#L259
