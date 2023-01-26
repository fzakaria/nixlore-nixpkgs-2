From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots: backport patch for free() of ununitialized
Date: Thu, 26 Jan 2023 12:47:56 +0000
Message-ID: <212298.c1404958740@nixpkgs.nixlore.dev>
In-Reply-To: <212298@nixpkgs.nixlore.dev>
References: <212298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212298#issuecomment-1404958740
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it a powerpc64le-linux-specific issue? Not seeing this on Hydra on aarch64-linux and x86_64-linux.

If you take a look at the code they are very obviously using an uninitialized variable.  And they admit so and fix it in the patch that is backported here.

The only mystery is why gcc doesn't produce a warning on x86_64 or aarch64.  It should.
