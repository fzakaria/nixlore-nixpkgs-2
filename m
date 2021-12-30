From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.libredirect: build empty outputs on static stdenv
Date: Thu, 30 Dec 2021 13:36:42 +0000
Message-ID: <152452.c1003032520@nixpkgs.nixlore.dev>
In-Reply-To: <152452@nixpkgs.nixlore.dev>
References: <152452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152452#issuecomment-1003032520
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not seem like a good solution to me. I'd rather see libredirect throw an explicit error when build statically rather than silently doing nothing, in virtue of the the principle of least surprise. If libredirect is only used in checkPhase, then this can be made conditional on stdenv.hostPlatform.isStatic and if the package really requires libredirect at build or runtime we get an explicit error message instead of a cryptic build failure.
