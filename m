From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin: download error
Date: Sun, 10 Jan 2021 22:05:22 +0000
Message-ID: <108954.c757551956@nixpkgs.nixlore.dev>
In-Reply-To: <108954@nixpkgs.nixlore.dev>
References: <108954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108954#issuecomment-757551956
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and now it builds fine with `nix shell nixpkgs#tor-browser-bundle-bin`. But I'm a quite confused, I thought updating channels was nothing I should be doing at all with flakes?

The general advice is more along the line of not mixing flakes and channels if possible. In your case what happens is your $NIX_PATH probably contains a reference to `/nix/var/nix/profiles/per-user/root/channels/nixos`, which is an out-of-date channel (installed by default because flakes are still experimental). What I do and what you might want to do is nuke root's channels, and set `nix.nixPath = [ "nixpkgs=${nixpkgs}" ]` to keep hyphenated commands up-to-date and happy during the transition period. ([example](https://github.com/nrdxp/nixflk/blob/9f561b8cead52cd7840ca0bcf75def8f9eb9d207/configuration.nix#L29))
