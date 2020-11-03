From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-20.09] Add ghc8102BinaryMinimal to stay within hydra limits on aarch64
Date: Tue, 03 Nov 2020 10:00:21 +0000
Message-ID: <102504.c721017690@nixpkgs.nixlore.dev>
In-Reply-To: <102504@nixpkgs.nixlore.dev>
References: <102504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102504#issuecomment-721017690
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect it will get into `cache.nixos.org` anyway but we'll see.

If hydra only pushes closures of attributes with non-nil `hydraPlatforms`, it should work out, because it's not a runtime dependency.
We should enforce that with `disallowedRequisites`. I'll check if that can work.
