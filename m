From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: `verify_SSL=>1` by default in HTTP::Tiny
Date: Sat, 20 Aug 2022 17:04:22 +0000
Message-ID: <187480.c1221368139@nixpkgs.nixlore.dev>
In-Reply-To: <187480@nixpkgs.nixlore.dev>
References: <187480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187480#issuecomment-1221368139
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some thoughts: 

It's likely that this will break stuff, like tests that connect to TLS servers with self signed certificates. I'll keep an eye on Hydra for this when it reaches staging-next.

But, breakage from modules/tools that connect to (invalid) HTTPS resources on the internet will be harder to catch since our tests are network isolated. But breaking insecure HTTPS usage would be a good thing, imho.
