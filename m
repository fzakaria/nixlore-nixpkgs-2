From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 22.1.4 -> 22.1.5
Date: Mon, 08 Aug 2022 20:20:50 +0000
Message-ID: <185699.c1208570980@nixpkgs.nixlore.dev>
In-Reply-To: <185699@nixpkgs.nixlore.dev>
References: <185699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185699#issuecomment-1208570980
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That most likely won't work, because the staging rebuilds are normally very large. (and ofborg tries to merge with newest version of the target branch)

~It already succeeded with `aarch64-darwin`, which is already a relief. :smile:~ (Too much coffee makes me see things that are not there)

But yeah, you're right, for `x86_64-darwin` I'll have to wait LLVM to build.

For reference, without the patch, this same version fails with:
```
Undefined symbols for architecture x86_64:
  "_dri_kms_driver_extensions", referenced from:
      _swkmsCreateNewScreen in libdri.a(dri_util.c.o)
  "_galliumdrm_driver_extensions", referenced from:
      _dri2CreateNewScreen in libdri.a(dri_util.c.o)
ld: symbol(s) not found for architecture x86_64
```
