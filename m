From: "thenbe" <thenbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Caddy 2: custom plugins support
Date: Fri, 05 Jul 2024 13:50:42 +0000
Message-ID: <89268.c2210916012@nixpkgs.nixlore.dev>
In-Reply-To: <89268@nixpkgs.nixlore.dev>
References: <89268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89268#issuecomment-2210916012
X-GitHub-Login: thenbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Posting here since this page still shows up prominently on search results.

I struggled with this recently, and I found two workarounds that do not require setting `sandbox=false`.

At first I got it working by following @curbengh's [guide](https://mdleom.com/blog/2021/12/27/caddy-plugins-nixos/) along with the heretic's way: https://zimbatm.com/notes/nix-packaging-the-heretic-way. Essentially, that meant setting `nix.settings.sandbox = relaxed`, then setting `__noChroot = true` in the derivation.

Then I found a solution which does not require messing with sandbox settings at all: https://github.com/NixOS/nixpkgs/issues/14671#issuecomment-1823526105.
