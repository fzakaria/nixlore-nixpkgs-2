From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level/config.nix: Add warnUndeclaredOptions
Date: Tue, 10 May 2022 02:07:17 +0000
Message-ID: <171014.r967085255@nixpkgs.nixlore.dev>
In-Reply-To: <171014@nixpkgs.nixlore.dev>
References: <171014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171014#pullrequestreview-967085255
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is a good step toward catching remaining untyped config keys. But in terms of catching typos, this current implementation may not be very useful because of lazy evaluation:

```console
$ nix-instantiate -E 'with import ./. { config = { warnUndeclaredOptions = true; allowUnfree = true; cudaSupport = true; }; }; caffe'
trace: warning: undeclared Nixpkgs option set: config.cudaSupport
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/ps8lgsw1q5wxs771d6yindyfs2zbs4b2-caffe-1.0.drv!bin
```

versus using the typo (note the extra `t`):

```console
$ nix-instantiate -E 'with import ./. { config = { warnUndeclaredOptions = true; allowUnfree = true; cudaSupportt = true; }; }; caffe'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/7wcp9xcr3k08a16d43ssfr8zl5sfh09x-caffe-1.0.drv!bin
```

Reviewed-by: zhaofengli <zhaofengli@users.noreply.github.com>
