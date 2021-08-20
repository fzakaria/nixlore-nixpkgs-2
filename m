From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v4l2loopback: Fix issue with buildEnv using bin output
Date: Fri, 20 Aug 2021 06:08:09 +0000
Message-ID: <134818.c902455795@nixpkgs.nixlore.dev>
In-Reply-To: <134818@nixpkgs.nixlore.dev>
References: <134818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134818#issuecomment-902455795
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest trying to find a different long-term solution than this PR.  `outputsToInstall` was designed for human envs; this way I think you'll be limiting availability of `v4l2loopback-ctl`.  Maybe `boot.extraModulePackages` should select default outputs differently (e.g. `pkgs.aggregateModules` generally).
