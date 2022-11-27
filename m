From: "zeri42" <zeri42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spring: use python3
Date: Sun, 27 Nov 2022 14:26:14 +0000
Message-ID: <202973.c1328258384@nixpkgs.nixlore.dev>
In-Reply-To: <202973@nixpkgs.nixlore.dev>
References: <202973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202973#issuecomment-1328258384
X-GitHub-Login: zeri42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I get the following error when trying to run `spring`
> > ```
> > [nix-shell:~/.cache/nixpkgs-review/pr-202973]$ ./results/spring/bin/spring
> > ./results/spring/bin/spring: /nix/store/v3kykyqz2nz9cbp7zhxxnbx6434vaqij-gcc-10.4.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.29' not found (required by /nix/store/k304mhzy9qsah5470ga30dzbx71qsm8j-openexr-2.5.8/lib/libIlmImf-2_5.so.26)
> > ```
> 
> Is that caused by this change?

It appears this package is broken in other ways. 

```
% nix-shell --pure -p spring --run spring
/nix/store/rp9zzdmpf3wggq2s6s5iz790gc0k668y-spring-105.0.1-1486-g8581792/bin/spring: /nix/store/v3kykyqz2nz9cbp7zhxxnbx6434vaqij-gcc-10.4.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.29' not found (required by /nix/store/k304mhzy9qsah5470ga30dzbx71qsm8j-openexr-2.5.8/lib/libIlmImf-2_5.so.26)
```

I think this should be handled in a separate issue.
