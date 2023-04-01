From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dontCheck` for haskell packages doesn't remove dependencies
Date: Sat, 01 Apr 2023 12:31:01 +0000
Message-ID: <224197.c1492957847@nixpkgs.nixlore.dev>
In-Reply-To: <224197@nixpkgs.nixlore.dev>
References: <224197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224197#issuecomment-1492957847
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more or less an implementation detail of how we use `callPackage`. The function expects a `fused-effects` argument, and if that is not in scope it fails. I would appreciate a fix for that but I don‘t know of one (at least not without butchering debugging).

Nevertheless `fused-effects` is only expected as a function argument. It will never be used in the function if you use `dontCheck` and `fused-effects` is only used in the test. That means you can fix your build by passing `fused-effects = null`.
