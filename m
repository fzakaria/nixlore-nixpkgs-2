From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modules/nix-daemon: Replace daemon(IO)NiceLevel options
Date: Wed, 22 Sep 2021 11:55:44 +0000
Message-ID: <138741.c924859069@nixpkgs.nixlore.dev>
In-Reply-To: <138741@nixpkgs.nixlore.dev>
References: <138741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138741#issuecomment-924859069
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps add a sentence like this to the options:
> 
> While a lower priority can improve system responsiveness during updates, it comes at the risk of slowing down or potentially starving crucial configuration updates, limiting your ability to fix problems during load.

I’ll add a note to the description.

I also wonder whether it would make sense to not expose the real‐time scheduling variants. I can’t think of a use case where having the nix-daemon and its children always pre‐empt every other thread on a system has any benefit.

For the CPU scheduling policy, the most useful variants in my opinion are `other`, `batch` and `idle`. For the I/O scheduling class it’s `best-effort` and `idle`. I could either add an explanation or warning to the description or simply remove the others.
