From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: populate ROOT_INCLUDE_PATH via the setupHook
Date: Tue, 06 Sep 2022 01:36:53 +0000
Message-ID: <189926.c1237569616@nixpkgs.nixlore.dev>
In-Reply-To: <189926@nixpkgs.nixlore.dev>
References: <189926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189926#issuecomment-1237569616
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question. Yes, I believe header-only libraries, like most of the `boost.dev`, should just work with this. And shared libraries can be picked up automatically if they have a `.rootmap` file and are in `LD_LIBRARY_PATH`. Otherwise, they will have to be declared with a `#pragma cling load("foo")`, or `R__LOAD_LIBRARY(foo)`, or a manual `.L foo`, or a `gSystem->Load("foo")` in `rootlogon.C`; well, something from this list should work.
