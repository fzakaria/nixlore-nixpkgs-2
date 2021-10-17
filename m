From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: FB_SIMPLE
Date: Sun, 17 Oct 2021 22:59:51 +0000
Message-ID: <142015.c945210146@nixpkgs.nixlore.dev>
In-Reply-To: <142015@nixpkgs.nixlore.dev>
References: <142015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142015#issuecomment-945210146
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And relatedly... `DRM_SIMPLEDRM` can't be `=y` (I think it's because `DRM` is `=m`)...

So we **must** rely on modules in stage-1, but modules in stage-1 are now "unreliable" to refer to as they break the build too easily as you can't trivially say "add this module if possible" or "fail when this other module is not available"... It's always all or nothing.
