From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cvxopt: use openblas for darwin
Date: Tue, 28 Nov 2023 04:36:44 +0000
Message-ID: <212983.c1829058326@nixpkgs.nixlore.dev>
In-Reply-To: <212983@nixpkgs.nixlore.dev>
References: <212983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212983#issuecomment-1829058326
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this change uses the wrong openblas library which causes this package to segfault in the tests, perhaps why the tests were disabled. openblas is ILP64 (uses 64 bit integer) but cvxopt only supports LP64 which is provided by openblasCompat. however, blas and lapack pseudo packages are available on darwin which are LP64.

PR #270016 fixes this and is ready for reviews!
