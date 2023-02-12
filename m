From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] binutils: symlink libraries and headers for "target" to lib/ and include/
Date: Sun, 12 Feb 2023 13:20:10 +0000
Message-ID: <213662.c1427031780@nixpkgs.nixlore.dev>
In-Reply-To: <213662@nixpkgs.nixlore.dev>
References: <213662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213662#issuecomment-1427031780
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I try to reproduce locally do you have a hydra link or build log by chance? I suspect `lib.optionalString (hostPlatform != targetPlatform)` should be `lib.optionalString (hostPlatform.config != targetPlatform.config)` instead as static vs non-static is not quite cross by `./configure`'s standard.
