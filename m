From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sage: post python-unstable/staging-next merge fixes
Date: Thu, 07 Apr 2022 12:10:01 +0000
Message-ID: <167679.c1091656773@nixpkgs.nixlore.dev>
In-Reply-To: <167679@nixpkgs.nixlore.dev>
References: <167679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167679#issuecomment-1091656773
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the fourth commit: Cython calls the C++ compiler, but we were setting only `CFLAGS`, not `CXXFLAGS`. Something in the setuptools 60 update (related to [this change, possibly](https://github.com/NixOS/nixpkgs/commit/73726ba87d5651f8cc318deceb6225bde35c5944#diff-a520b54119cbbac68a29d8cb41c7b55d815086a69dc86f8dae612fbb50b4b065R35)) exposed this as a problem.
