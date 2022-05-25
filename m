From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.types: Add deferredModule
Date: Wed, 25 May 2022 16:00:38 +0000
Message-ID: <163617.c1137474704@nixpkgs.nixlore.dev>
In-Reply-To: <163617@nixpkgs.nixlore.dev>
References: <163617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163617#issuecomment-1137474704
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found an additional use case ([flake.parts](https://flake.parts)) where I need "static" modules with option docs support, similar to `submoduleWith`.

I've noticed that we can't preserve the location info of such modules yet, just like the modules passed to `submoduleWith` don't support this. We can solve this issue separately, perhaps even by using `unsafeGetAttrPos`, which would be more valuable than `_file` anyway.
