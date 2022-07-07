From: "korthout" <korthout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-escpr2: 1.1.38 -> 1.1.42
Date: Thu, 07 Jul 2022 17:34:14 +0000
Message-ID: <143639.c1177976919@nixpkgs.nixlore.dev>
In-Reply-To: <143639@nixpkgs.nixlore.dev>
References: <143639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143639#issuecomment-1177976919
X-GitHub-Login: korthout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I was attempting to fix this but even bumping to 0.0.7 doesn't help. I suggest we revert to 0.0.5

@domenkozar This is an old issue, but I think I've pinpointed the error. If you have the time, please update to `v0.0.8` by changing the checkout-action step configuration to use only the defaults (i.e. `- uses: actions/checkout@v2` no `with` needed). Please let me know if I can assist you with this in any way.

This update should also massively speed up the checkouts in your workflow, as [it's currently configured to fetch all history for all branches and tags](https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/backport.yml#L20) with `fetch-depth: 0`, while by default it only fetches 1 commit. Note that the newer `v0.0.8` is [more resilient](https://github.com/zeebe-io/backport-action/releases/tag/v0.0.8) than `v0.0.7`, and further improvements should be coming now that I've finally got testing under control. 

Details on the error: `v0.0.6` of the backport-action and higher expect to be run after a checkout of the pull request **base** branch (this is the default for the checkout action). However, at the time the checkout action in your backport workflow [was configured to checkout the pull request **head** branch](https://github.com/NixOS/nixpkgs/blob/7e3ba3e88b02c8b780075f87a3c6282eace0878e/.github/workflows/backport.yml#L12-L13). I was able to reproduce this [here](https://github.com/korthout/backport-action-test/runs/7238095463?check_suite_focus=true) with just [this change](https://github.com/korthout/backport-action-test/commit/2a348b20d3457ff23f777cb4a6453cbd8e3bee66) on `v0.0.7`.
