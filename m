From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] buildGoModule: use proxyVendor instead of runVend
Date: Sat, 02 Jul 2022 20:03:53 +0000
Message-ID: <152935.c1172953359@nixpkgs.nixlore.dev>
In-Reply-To: <152935@nixpkgs.nixlore.dev>
References: <152935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152935#issuecomment-1172953359
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to note here that `proxyVend = true` didn't work as a "drop-in" replacement for `runVend` in case of a package I maintain (I get errors like `cannot find package "." in:`). I don't have the time or energy to debug this or why it's happpening, but for anyone else looking for a quick-and-dirty solution to get back the old behavior, just get the `vend` package somehow (e.g. pull an older nixpkgs revision) and then add

```
    overrideModAttrs = n: {
      postBuild = ''
        rm vendor -rf
        ${vend}/bin/vend
      '';
    };
```

to your `buildGoModule`.
