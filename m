From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr_2: fix CVE-2021-3933, enable tests
Date: Wed, 31 May 2023 09:48:40 +0000
Message-ID: <234754.c1569860332@nixpkgs.nixlore.dev>
In-Reply-To: <234754@nixpkgs.nixlore.dev>
References: <234754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234754#issuecomment-1569860332
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@riscle:
> _Are we still unable to kill `openexr_2`?_

The current default is `openexr_2`: https://github.com/NixOS/nixpkgs/blob/2de862f1467fe5f89e2d6895b1e97fabc443cd14/pkgs/top-level/all-packages.nix#L23397. Many packages depend on `openexr`, so the first step in killing `openexr_2` would be to move all those reverse dependency packages to `openexr_3` one by one.  

In a very quick test I see at least `opencv` and `libjxl` fail to build with `openexr_3`.
