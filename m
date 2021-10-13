From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: fix power management assertion
Date: Wed, 13 Oct 2021 17:05:50 +0000
Message-ID: <141335.c942529230@nixpkgs.nixlore.dev>
In-Reply-To: <141335@nixpkgs.nixlore.dev>
References: <141335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141335#issuecomment-942529230
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after reviewing the logic a bit, this would actually mistakenly allow a situation where if `powerManagement.enable == false` and `powerManagement.finegrained == true` while `offloadCfg.enable == false` it would still evaluate to `true` for the assertion and allow `finegrained` when offload isn't enabled, which is exactly what we are trying to avoid.

Therefore, I think we should go with #141528 instead.
