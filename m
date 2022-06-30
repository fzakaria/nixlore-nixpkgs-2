From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] builders/writeHaskell: build with threaded GHC runtime
Date: Thu, 30 Jun 2022 07:21:23 +0000
Message-ID: <179586.r1024388004@nixpkgs.nixlore.dev>
In-Reply-To: <179586@nixpkgs.nixlore.dev>
References: <179586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179586#pullrequestreview-1024388004
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It seems unlikely that people will use `writeHaskell` for GUI applications or such, where you might still need the non-threaded variant, so threaded is a good default I think.
Checked:
* produces a binary with `rts_thr` by default
* passing `ghcArgs = ["-threaded"];` works and does not change the hash (so it gets deduped) 
* if `threadedRuntime` is set to false produces a binary with `rts_v`

Reviewed-by: xaverdh <xaverdh@users.noreply.github.com>
