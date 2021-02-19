From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgithub: support for sparse checkouts
Date: Fri, 19 Feb 2021 14:53:23 +0000
Message-ID: <113689.c782123894@nixpkgs.nixlore.dev>
In-Reply-To: <113689@nixpkgs.nixlore.dev>
References: <113689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113689#issuecomment-782123894
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SCOTT-HAMILTON What about:
```bash
git clone --filter=tree:0 --no-checkout --depth=1 https://github.com/openbsd/src.git
cd src/
git sparse-checkout init --cone
git sparse-checkout set usr.bin/make
git fetch --depth=1 origin e5d32326ca316ca97670d484b46db42e9d6da269
git checkout e5d32326ca316ca97670d484b46db42e9d6da269
```
