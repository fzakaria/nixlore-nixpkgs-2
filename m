From: "lapp0" <lapp0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2Packages.PyJWT fails to build
Date: Thu, 06 May 2021 08:45:04 +0000
Message-ID: <121883.c833349281@nixpkgs.nixlore.dev>
In-Reply-To: <121883@nixpkgs.nixlore.dev>
References: <121883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121883#issuecomment-833349281
X-GitHub-Login: lapp0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how many depend on python2 `PyJWT`. Ideally unsupported versions of python are phased out.

I'm a bit confused here, this comment from April 2020 said `nixops` is python3 only  https://github.com/NixOS/nixops/issues/504#issuecomment-616705682

However, 
```
nix-store -q --referrers /nix/store/1sil47bdavwacfanpqlpw2dlpprpxb09-python2.7-PyJWT-2.0.1.drv

/nix/store/7n78bd1zqazqiq9x0my2x8l5xjg46sq1-shell.drv
/nix/store/9hkzmbmy7vlvrk50rv0iwigxkal3wrcb-python2.7-adal-1.2.6.drv
```

```
nix-store -q --referrers /nix/store/9hkzmbmy7vlvrk50rv0iwigxkal3wrcb-python2.7-adal-1.2.6.drv

/nix/store/bzjrqiwsdz9is1xkwq5n3vd45ch1fldb-nixops-1.7.drv
````

Is the actual bug that `nixops` depends on python2 `adal` when it shouldn't?
