From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixosTest`: How to get `stdout`/`stderr` as they come during a `execute` or `succeed`?
Date: Mon, 13 Mar 2023 17:40:32 +0000
Message-ID: <219352.c1466608072@nixpkgs.nixlore.dev>
In-Reply-To: <219352@nixpkgs.nixlore.dev>
References: <219352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219352#issuecomment-1466608072
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do the same with some Haskell programs that are actually test suites that call into some apis or do some webdriver browsing. This is so useful to me that I'd promote this use case. We could have an example in the manual, and promote it on the nixos.org site.

Having to explain `>&2` is weird though, because you'd have to explain that `succeed` reads stdin and blocks for whatever reason. I'm still in favor of soft-deprecating the current methods, because they're not descriptive enough. Do we want the test framework to be full of idiosyncrasies or do we want it to be an easy to understand interface?
It would also be nice to preserve the command's ANSI colors and such.
