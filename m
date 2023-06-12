From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronin: 2.0.1 -> 2.0.3
Date: Mon, 12 Jun 2023 18:19:48 +0000
Message-ID: <236278.c1587846621@nixpkgs.nixlore.dev>
In-Reply-To: <236278@nixpkgs.nixlore.dev>
References: <236278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236278#issuecomment-1587846621
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. I've looked into this a bit more, but I am still not sure that I understand what should happen here. This `ronin` package (and possibly the upstream too? I didn't look too hard) depend on a `ronin-code-asm` gem, which in turn depends on `ruby-yasm`, which is the ACTUAL GEM that needs the `yasm` binary in the runtime path. (This should've been clear from the comment you left. I blame having a newborn and a toddler in the house simultaneously.)

Normally, I would insist that this be fixed for `ruby-yasm` itself, but because of the way we're packaging ruby things here, I don't think I *can* insist on that, as there's no Nix native install of `ronin-code-asm` where we can enforce that.

I don't like it, but I think the answer here is "Wrap the binaries and require the user to handle the library use case themselves.". I don't know of a cleaner solution, since running as a library is going to use the runner's shell environment and there's no way to intervene. I wonder if @ocfox or @marsam have any ideas here?
