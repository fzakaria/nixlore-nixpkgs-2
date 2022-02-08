From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootstrap-tools: disable iconv for the `hello` test
Date: Tue, 08 Feb 2022 08:39:31 +0000
Message-ID: <158517.c1032350141@nixpkgs.nixlore.dev>
In-Reply-To: <158517@nixpkgs.nixlore.dev>
References: <158517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158517#issuecomment-1032350141
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is: https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin

I agree it's easy to miss.  For example once I forgot about it when comparing regressions from `master` to `staging-next` (now it needs a separate comparison with a different jobset).

Keeping the platform in a separate jobset (for now) was a decision of the infra team.  Based on experience so far (e.g. the `staging-next` jobset), I believe Hydra+channels will run fine after extending the `trunk` jobset (and disabling `nixpkgs-unstable-aarch64-darwin` jobset I guess)... but I'd at least ask @grahamc for confirmation.  And it _might_ be better to wait until the usual physical M1 machines finish their move.
