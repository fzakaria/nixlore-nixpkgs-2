From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] development/libraries/glibc: work around glibc tuple-parsing bug
Date: Fri, 18 Mar 2022 05:07:25 +0000
Message-ID: <163401.c1072036322@nixpkgs.nixlore.dev>
In-Reply-To: <163401@nixpkgs.nixlore.dev>
References: <163401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163401#issuecomment-1072036322
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you paste the error? If we can fix it with a newer GNU config, we should do that instead.

It's [this](https://github.com/NixOS/nixpkgs/pull/161158#discussion_r819147858).

Copy/paste of that comment:

------------------------------------------------------------------------------------

> I seem to remember this coming up as well while building `glibc`.

Ah yes, I stumbled across it again.

For posterity, to reproduce this issue, grab https://github.com/a-m-joseph/nixpkgs/tree/mips64el-support-first-steps-glibc-needs-to-parse-without-64-in-arch and then:

```
nix-build . -A pkgs.pkgsCross.mips64el-linux-gnuabi64.pkgsStatic.nix_2_4
```

... the build of `/nix/store/c36jzwynkpm4bp2ji1p2nszh5lm0rkp4-glibc-static-mips64el-unknown-linux-muslabi64-2.33-108.drv` will give you:

```
This configuration not matched in ../abi-tags
```

------------------------------------------------------------------------------------

I'm doing a rebuild to get the lines preceding that in case they help.
