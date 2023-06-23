From: "straight-shoota" <straight-shoota@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crystal package not building with configured `MACOSX_DEPLOYMENT_TARGET`
Date: Fri, 23 Jun 2023 08:22:54 +0000
Message-ID: <219512.c1603914408@nixpkgs.nixlore.dev>
In-Reply-To: <219512@nixpkgs.nixlore.dev>
References: <219512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219512#issuecomment-1603914408
X-GitHub-Login: straight-shoota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@HertzDevil [pointed out](https://github.com/crystal-lang/crystal/issues/13594#issuecomment-1603673602) that the Crystal compiler drops the deployment target version for x86_64, but not aarch64.
That seems to be an omission and should be fixed with https://github.com/crystal-lang/crystal/pull/13597

Can someone try this patch and confirm that it solves this issue?
Applying this patch would be an alternative to https://github.com/NixOS/nixpkgs/pull/223901 as a short-term fix.
