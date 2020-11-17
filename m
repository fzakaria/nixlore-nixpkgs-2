From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gstreamer: 1.16.2 -> 1.18.0
Date: Tue, 17 Nov 2020 10:51:55 +0000
Message-ID: <99345.c728849170@nixpkgs.nixlore.dev>
In-Reply-To: <99345@nixpkgs.nixlore.dev>
References: <99345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99345#issuecomment-728849170
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr found that this broke `aarch64`: https://hydra.nixos.org/build/130355045/nixlog/42

```
Has header "bcm_host.h" : NO 

sys/rpicamsrc/meson.build:30:4: ERROR: Problem encountered: Could not find bcm_host.h. Please pass the location of this header via -Drpi-header-dir=/path
```

I had tried to use ofborg to figure out whether the upgrade breaks other arches, but I couldn't tell, because staging was apparently broken on on aarch64 at the time:

https://github.com/NixOS/nixpkgs/pull/99345/checks?check_run_id=1300702358

and I don't have an aarch64 device on which I could test it well.

**I think our CI story for this isn't good yet.** I think ofborg should also test staging PRs against `nixpkgs-unstable` to be able to tell quickly whether they would work at all. Otherwise it'll always be a blind shot.

---

Extracted into #104099
