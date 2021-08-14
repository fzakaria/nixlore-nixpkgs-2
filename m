From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liburcu: 0.12.2 -> 0.13.0
Date: Sat, 14 Aug 2021 18:58:31 +0000
Message-ID: <134049.c898945426@nixpkgs.nixlore.dev>
In-Reply-To: <134049@nixpkgs.nixlore.dev>
References: <134049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134049#issuecomment-898945426
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:

```
builder for '/nix/store/vd4vav525qn63hx2rkv398dn8fnppw7a-lttng-ust-2.10.5.drv' failed with exit code 1; last 10 log lines:
  checking for pthread_setname_np in -lpthread... yes
  checking for dlfcn.h... (cached) yes
  checking whether RTLD_DI_LINKMAP is declared... yes
  checking urcu-bp.h usability... yes
  checking urcu-bp.h presence... yes
  checking for urcu-bp.h... yes
  checking for _cds_lfht_new in -lurcu-cds... yes
  checking caa_likely()... yes
  checking for synchronize_rcu_bp in -lurcu-bp... no
  configure: error: Cannot find liburcu-bp lib. Use LDFLAGS=-Ldir to specify its location.
```

(though `nixpkgs-review` reveals no new failures on macos 10.15, also `nixosTests.knot` passes)
