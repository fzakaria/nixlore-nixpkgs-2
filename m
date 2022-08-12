From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-08-06
Date: Fri, 12 Aug 2022 11:17:42 +0000
Message-ID: <185426.c1213002038@nixpkgs.nixlore.dev>
In-Reply-To: <185426@nixpkgs.nixlore.dev>
References: <185426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185426#issuecomment-1213002038
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's some choice of more problematic dependencies with counts from nix-review-tools [report](https://malob.github.io/nix-review-tools-reports).  Only those [regressing since master](https://hydra.nixos.org/eval/1775625?compare=1775597#tabs-now-fail), verified locally on x86_64-linux (but usually regressed cross-platform):
- [x] [`python310Packages.loguru`](https://hydra.nixos.org/build/186649877) (166)
- [x] [`python310Packages.cattrs`](https://hydra.nixos.org/build/186612974) (72)
  https://github.com/python-attrs/cattrs/pull/295
- [x] [`libsForQt5.mailcommon`](https://hydra.nixos.org/build/187084541) (48)

- - -
In nix-review-tools reports it can be confusing that builds fixed by a restart are still shown as failed.  And running a new eval after success apparently doesn't help, probably due to some caching.  Also for staging-* it would be perhaps better to show diff against target branch.
