From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtf: 0.31.0 -> 0.32.0
Date: Mon, 28 Sep 2020 07:08:59 +0000
Message-ID: <98622.c699822386@nixpkgs.nixlore.dev>
In-Reply-To: <98622@nixpkgs.nixlore.dev>
References: <98622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98622#issuecomment-699822386
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build OK on `x64 linux`, but build FAILS on `x64 darwin`:
> 
> ```
> go: downloading github.com/huandu/xstrings v1.2.0
> go: downloading github.com/fatih/color v1.7.0
> go: downloading github.com/mndrix/tap-go v0.0.0-20170113192335-56cca451570b
> go: downloading github.com/hashicorp/hcl v1.0.0
> go: downloading github.com/smartystreets/assertions v0.0.0-20180927180507-b2de0cb4f26d
> installing
> hash mismatch in fixed-output derivation '/nix/store/cbn96y1r2h21a9zrsrr1ffgm25nlbcgg-wtf-0.32.0-go-modules':
>   wanted: sha256:0l1q29mdb13ir7n1x65jfnrmy1lamlsa6hm2jagf6yjbm6wf1kw4
>   got:    sha256:0p4cy7snxkx5in7c0nsy6bm0f1gn297rzwalm5rdfvhgdlb102nw
> cannot build derivation '/nix/store/hfkjz60aksbgy7x9xmrbbbi30rjmzmp7-wtf-0.32.0.drv': 1 dependencies couldn't be built
> error: build of '/nix/store/hfkjz60aksbgy7x9xmrbbbi30rjmzmp7-wtf-0.32.0.drv' failed
> ```

I have no idea whether this is the right thing to do (it feels wrong...), but I changed the vendor SHA based on the platform.
