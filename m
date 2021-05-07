From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix derivations setting `createFindlibDestdir` in `nix-shell`
Date: Fri, 07 May 2021 09:03:07 +0000
Message-ID: <121992.c834192165@nixpkgs.nixlore.dev>
In-Reply-To: <121992@nixpkgs.nixlore.dev>
References: <121992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121992#issuecomment-834192165
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it'd be preferrable to inject this feature into the `installPhase` (by appending to the `preCheck` hook maybe?) rather than doing something in the setup hook at all times and ignoring it when it fails.

This is especially an issue since you can get a [`nix-shell` which can write to `/nix/store`](https://github.com/NixOS/nix/issues/4337)
