From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] traefik: add patch for CVE-2021-27375
Date: Thu, 25 Mar 2021 22:48:02 +0000
Message-ID: <117536.c807656811@nixpkgs.nixlore.dev>
In-Reply-To: <117536@nixpkgs.nixlore.dev>
References: <117536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117536#issuecomment-807656811
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This can be a dangerous practice if patches depend on other commits to fully fix a security issue and the patch was not fully validated.

If you're uncomfortable with that you shouldn't run Debian or Ubuntu.

I don't tend to blindly apply patches without a good attempt to understand them, and in ideal cases like this one, the patch itself includes tests which would fail if the issue were not fixed. In many cases, the CVE description links to the patch for the fix, with this being the presumed intention. And of course, packages with tests enabled (that pass) go to increase my confidence further. Without sufficient confidence, I won't propose a backport.

As for openssl, it's merely an example from today where an issue was _introduced_ quite recently. Someone upgrading from the `g` release to `h` back in October with the idea that it would be more secure would have actually opened themselves up to a new flaw.
