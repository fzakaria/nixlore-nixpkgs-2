From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makemkv: add jre_headless PATH through the wrapper
Date: Thu, 12 Nov 2020 19:04:50 +0000
Message-ID: <103085.c726277493@nixpkgs.nixlore.dev>
In-Reply-To: <103085@nixpkgs.nixlore.dev>
References: <103085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103085#issuecomment-726277493
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this work for `makemkvcon`?

Yes:

```
❯ grep "headless" result/bin/makemkvcon    
export PATH='/nix/store/sdwcd89l0l1pvibypfxv5vvj8v6p6lc9-openjdk-headless-14.0.2-ga/bin'${PATH:+':'}$PATH
```

But this is a side-effect of `makemkvcon` being Qt-wrapped, which it probably shouldn't.
