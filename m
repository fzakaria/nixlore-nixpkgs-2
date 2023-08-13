From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] google-cloud-cpp: 2.4.0 -> 2.14.0
Date: Sun, 13 Aug 2023 16:45:29 +0000
Message-ID: <248536.c1676409299@nixpkgs.nixlore.dev>
In-Reply-To: <248536@nixpkgs.nixlore.dev>
References: <248536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248536#issuecomment-1676409299
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails because `grpc` currently pins an older version of abseil. Just unpinning solves the immediate problem, but we still end up with 2 copies of abseil because of the `cxxStandard` override used for `grpc`. The problem would go away with #196718, but that PR seems to have little hope.
