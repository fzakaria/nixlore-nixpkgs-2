From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: virtualbox-modules-7.0.8 with kernel 6.4.10
Date: Mon, 14 Aug 2023 19:50:20 +0000
Message-ID: <249138.c1677965249@nixpkgs.nixlore.dev>
In-Reply-To: <249138@nixpkgs.nixlore.dev>
References: <249138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249138#issuecomment-1677965249
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Has been reported upstream](https://www.virtualbox.org/ticket/21796) and the cause identified to be a move of some code between kernel files.

[This thread](https://forum.siduction.org/index.php?topic=9084.msg72003#msg72003) includes the fix which seems to be a simple off-by-one version check.

```
/usr/src/virtualbox-7.0.10/vboxnetflt/linux/VBoxNetFlt-linux.c line 50 reads:

#if RTLNX_VER_MIN(6,5,0)

But the current kernel is still 6.4. So you have to change the line into

#if RTLNX_VER_MIN(6,4,0)
```

Can we apply this patch ourselves until upstream makes a new release?
