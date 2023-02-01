From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfabric: revert to 1.15.1
Date: Wed, 01 Feb 2023 12:11:03 +0000
Message-ID: <212961.c1411957964@nixpkgs.nixlore.dev>
In-Reply-To: <212961@nixpkgs.nixlore.dev>
References: <212961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212961#issuecomment-1411957964
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the package work with `enableOpx = false` on x86_64-linux? I can't find a machine to test it on now, but if it doesn't, I guess I'm OK to revert it.

The Opx switch has no effect on the failure. I tested different combinations and came to the conclusion that it is a bug that was introduced somewhere are after version 1.15.1 I tried to track down the exact version by bisecting `libfabric` but failed (there is another bug before which causes the test to hang instead).
