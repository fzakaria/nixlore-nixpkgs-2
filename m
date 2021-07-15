From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceres-solver: 2.0.0 propagate dependencies
Date: Thu, 15 Jul 2021 14:16:00 +0000
Message-ID: <130268.c880731444@nixpkgs.nixlore.dev>
In-Reply-To: <130268@nixpkgs.nixlore.dev>
References: <130268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130268#issuecomment-880731444
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does increase the closure size, but in this particular case there is no need to fix this by splitting outputs because Ceres is built as a static library, which should never become part of the runtime closure of downstream packages. If anyone ever changes this package to be built as a shared library (which is supported but not the default), then they will need to deal with this problem.

Also, looking through [`CeresConfig.cmake`](https://github.com/ceres-solver/ceres-solver/blob/2.0.0/cmake/CeresConfig.cmake.in), it appears that Eigen should also be propagated.
