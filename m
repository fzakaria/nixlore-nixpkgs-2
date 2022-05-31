From: "mehmooda" <mehmooda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gstreamer-good: support cross-compilation
Date: Tue, 31 May 2022 23:08:32 +0000
Message-ID: <175647.c1142720364@nixpkgs.nixlore.dev>
In-Reply-To: <175647@nixpkgs.nixlore.dev>
References: <175647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175647#issuecomment-1142720364
X-GitHub-Login: mehmooda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So libshout is using AC_CHECK_PROG with pkg-config rather than AC_CHECK_TOOL which would have found the target prefixed version. So either
1) add pkg-config to depsBuildBuild or 
2) fix the configure.ac with a patch and run autoreconfHook. 

Personally I'd rather patch and not have to think about depsBuildBuild. But either works I guess.
