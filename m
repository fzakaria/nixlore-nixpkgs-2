From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ginkgo: fix test falures
Date: Wed, 13 Apr 2022 15:01:54 +0000
Message-ID: <168493.c1098161237@nixpkgs.nixlore.dev>
In-Reply-To: <168493@nixpkgs.nixlore.dev>
References: <168493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168493#issuecomment-1098161237
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ah awesome rocket. I'll add a note that this can be removed when `#167912` hits master
> 
> While we're on the topic of `buildGoModule`, I still have a couple long standing issues with it
> 
> `$checkFlags` passed in to buildGoDir in the check phase actually breaks everything if it's actually set in nix :sweat_smile: Also `subPackages` is super useful for when I want to build just 1 thing e.g. `cmd/somedir` and ignore all the other utility tools in the repo & you don't need to keep it updated constantly compared to excluding, but `subPackages` also limits the tests and means a bunch of go packages run no tests

Yeah this feels awkward to me too. It probably makes most sense to be explicit with something like `buildPackages` == `subPackages` but only for builds. And then do something sane for tests (maybe `if -n subPackages && -z buildPackages` apply `excludePackages`). I wouldn't want to get rid of subPackages, but maybe it'd be worth it. Either way I think it'd be best to do that after ZHF as I think things are taking a little longer to go through while trying to stabilize everything.
