From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] virtualbox: 7.0.8 -> 7.0.10
Date: Wed, 16 Aug 2023 06:21:03 +0000
Message-ID: <249369.c1680027764@nixpkgs.nixlore.dev>
In-Reply-To: <249369@nixpkgs.nixlore.dev>
References: <249369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249369#issuecomment-1680027764
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This build error is not a regression of this PR:

```
$ nix-build -A linuxPackages_latest.virtualbox
[...]
/build/virtualbox-7.0.8-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c:1568:40: error: implicit declaration of function 'skb_gso_segment'; did you mean 'skb_gso_reset'? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
 1568 |             struct sk_buff *pSegment = skb_gso_segment(pBuf, 0 /*supported features*/);
      |                                        ^~~~~~~~~~~~~~~
      |                                        skb_gso_reset
```
