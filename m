From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] configd: fix build with newer LLVM and bootstrap
Date: Sun, 04 Jun 2023 13:37:08 +0000
Message-ID: <234857.c1575572642@nixpkgs.nixlore.dev>
In-Reply-To: <234857@nixpkgs.nixlore.dev>
References: <234857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234857#issuecomment-1575572642
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toonn I think I fixed the infinite recursion. The problem with making configd use SDK headers is building the SDK requires Python, which requires configd. I swapped to a minimal Python and overrode xar not to need Python. Unfortunately, this one slipped through the cracks because the gnugrep issue has made it difficult to continue testing on x86_64-darwin.
