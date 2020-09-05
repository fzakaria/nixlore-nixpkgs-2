From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "texinfo: patch cross-build in non-interactive build mode"
Date: Sat, 05 Sep 2020 16:29:39 +0000
Message-ID: <97218.c687632714@nixpkgs.nixlore.dev>
In-Reply-To: <97218@nixpkgs.nixlore.dev>
References: <97218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97218#issuecomment-687632714
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 In think this PR reverts the wrong part of the PR introducing the issue (#95910). The update to texinfo 6.7 requires `libintl.h` which is provided by (g-/musl-) libc on Linux. I don't know how that is handled on Darwin but apparently not.
