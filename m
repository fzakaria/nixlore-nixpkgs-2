From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tests.trivial is always a changed path
Date: Tue, 18 May 2021 20:54:10 +0000
Message-ID: <123572.c843556041@nixpkgs.nixlore.dev>
In-Reply-To: <123572@nixpkgs.nixlore.dev>
References: <123572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123572#issuecomment-843556041
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're absolutely right, but I don't think I see the impact of this fact.
It's not recursed into (no `recurseIntoAttrs`/`recurseForDerivations`) and it's not even built by ofborg. #123369

The test needs to compare `nix-store -q` results, but perhaps the actual evaluation can be removed from it; injected as store paths by the test runner instead. It won't make the test easier to read :(
