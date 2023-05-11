From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: set NIX_COREFOUNDATION_RPATH via hook
Date: Thu, 11 May 2023 00:43:02 +0000
Message-ID: <230870.c1542982124@nixpkgs.nixlore.dev>
In-Reply-To: <230870@nixpkgs.nixlore.dev>
References: <230870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230870#issuecomment-1542982124
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the test. That really helped. The approach I was taking didn’t work. I ended up adding a hook in final `extraBuildInputs` that gets dropped in a cross build. I’m building x86_64-darwin and aarch64-darwin now to confirm the hook works as expected and also plays nicely with the impure CoreFoundation’s own hook on x86_64-darwin.

What a coincidence; I didn't want to burden you with extra work so I *just now* completed a build with your PR. I reached the same conclusions as you, that the `targetPlatform` approach didn't work. Thanks for looking into this.
