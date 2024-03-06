From: "kczulko" <kczulko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturinBuildHook: specify python interpreter
Date: Wed, 06 Mar 2024 13:15:12 +0000
Message-ID: <116001.c1980851873@nixpkgs.nixlore.dev>
In-Reply-To: <116001@nixpkgs.nixlore.dev>
References: <116001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116001#issuecomment-1980851873
X-GitHub-Login: kczulko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I came to this issue while cross-compiling from host `x86_64-linux` to target `aarch64-multiplatform`. This patch more less helped. However, I had to adjust it in the following way:
```
+        --interpreter python3.11 \
```
otherwise I was getting this:
```
Caused by: Python interpreter should be a kind of interpreter (e.g. 'python3.8' or 'pypy3.9') when cross-compiling, got path to interpreter: /nix/store/y027d3bvlaizbri04c1bzh28hqd6lj01-python3-3.11.7/bin/python
```
