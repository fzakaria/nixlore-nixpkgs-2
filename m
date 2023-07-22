From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-07-17
Date: Sat, 22 Jul 2023 05:41:29 +0000
Message-ID: <244111.c1646496575@nixpkgs.nixlore.dev>
In-Reply-To: <244111@nixpkgs.nixlore.dev>
References: <244111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244111#issuecomment-1646496575
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there's just one more case of many builds regressing due to a single failure:
- [x] `python3Packages.opentelemetry-api`  (all platforms)
  https://hydra.nixos.org/build/228180229/nixlog/3/tail

Overall a few hundred builds regressed.  I expect much is due to boost update (PR #240604) and can be worked around by simply pinning the failed packages to an older version. A good comparison should be
 https://hydra.nixos.org/eval/1797772?compare=1797763#tabs-now-fail
