From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME module hitting account rate limits due to simultaneous cert creation
Date: Sun, 01 Nov 2020 22:44:04 +0000
Message-ID: <101981.c720163514@nixpkgs.nixlore.dev>
In-Reply-To: <101981@nixpkgs.nixlore.dev>
References: <101981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101981#issuecomment-720163514
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not a bad idea but the only way to do it is still to run lego, so I would need some sort of dummy domain to hit ACME with, and doing that on all Nix hosts worldwide might be a bit undesirable ;) 

My initial plan was to make all certs sharing an account folder depend on the first cert declared. In theory that would solve the issue but it assumes that none of the other certs make any writes at all and I don't know enough about lego's inner workings to know that. This would also affect your solution.

The solution proposed in #102387 utilising systemd mutexes (muticies? muti?) should solve the issue. I'll make sure there's a test for a multi-cert renew there too.
