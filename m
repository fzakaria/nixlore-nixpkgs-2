From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newlib: fix build of nano variant on non-ARM architectures
Date: Sat, 24 Jun 2023 11:19:25 +0000
Message-ID: <239561.r1496530754@nixpkgs.nixlore.dev>
In-Reply-To: <239561@nixpkgs.nixlore.dev>
References: <239561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239561#pullrequestreview-1496530754
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me and seems to work, but I think we should add a check at the end that `$out` is empty. Seems like sometimes newlib decides that it can't build anything (e.g. when cross compiling to riscv64-linux) and `$out` ends up being an empty directory. In such cases the package build should fail (be it just to save someone a lot of confusion down the line.
