From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 14.0.5 -> 14.1.0
Date: Sat, 24 Jul 2021 21:31:53 +0000
Message-ID: <131017.c886113659@nixpkgs.nixlore.dev>
In-Reply-To: <131017@nixpkgs.nixlore.dev>
References: <131017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131017#issuecomment-886113659
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that's fair. The point is to prioritize keeping important packages that are likely to pose security risks up-to-date in stable. GitLab is one of those packages. We're not a big team keeping GitLab updated in NixOS, so yes, diverging branches can significantly impact our ability to keep it up-to-date. In case updating the package would cause major breakage, we wouldn't backport the update to stable.

As for why I'm not just running off of master on my production system - severely breaking changes get added to master, which can affect the stability and availability of packages for extended periods of time. Compiler updates, changes to how frameworks are handled, breaking major version upgrades of core dependencies, etc. I want to run a secure and up-to-date version of GitLab, a leaf package, on a stable base.
