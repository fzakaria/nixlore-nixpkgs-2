From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] development/libraries/glibc: work around glibc tuple-parsing bug
Date: Mon, 04 Apr 2022 21:13:16 +0000
Message-ID: <163401.c1088018791@nixpkgs.nixlore.dev>
In-Reply-To: <163401@nixpkgs.nixlore.dev>
References: <163401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163401#issuecomment-1088018791
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I am confused why we are building glibc when we are trying to use musl!

It was somewhere within

```
nix-build . -A pkgs.pkgsCross.mips64el-linux-gnuabi64.pkgsStatic.nix_2_4
```

... I'm rebuilding with this patch reverted to find the exact reason.  Yeah, I recall being surprised by that too.

Note that you need to be cross-compiling a static binary.  Although this sounds esoteric it is incredibly useful for producing the initial `nix` binary to be used on a brand-new platform.  Otherwise you end up with a dynamically-linked `nix` that expects to find its shared libraries in `/nix/store`, but if you put them there manually you're doing some pretty shady stuff to what will become the target machine's store.  I've done this, and it seems to sorta work, but probably isn't such a great idea.

I also think it would be nice if Hydra built static `nix` binaries for all the platforms it produces `bootstrap-files` for.  I'll submit a PR for that soon.
