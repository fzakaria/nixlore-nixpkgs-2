From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/binfmt: add interpreter path to sandbox
Date: Thu, 22 Dec 2022 19:00:04 +0000
Message-ID: <132694.c1363238310@nixpkgs.nixlore.dev>
In-Reply-To: <132694@nixpkgs.nixlore.dev>
References: <132694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132694#issuecomment-1363238310
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's a pretty minor change and quite useful!

There could still be some additional improvements made here:
- constructing `interpreterSandboxPath` out of string context rather than `dirOf` (for a bit more robustness when a non-bin path is used)
    - possibly making it recursive and capture the whole closure? I forget if that's necessary...
- replacing `throw` with a `mkIf` when an unknown arch is used, to make it easier for completely custom entires to be added by users

but that's a little out of scope (and requires a bit more attention, is a more precarious change)...
