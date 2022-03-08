From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos/luksroot: Add `askForPin` option
Date: Tue, 08 Mar 2022 15:47:21 +0000
Message-ID: <149241.c1061922002@nixpkgs.nixlore.dev>
In-Reply-To: <149241@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241#issuecomment-1061922002
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @jmbaur I've been using this change on my own NixPkgs repo, since this isn't merged yet. I found some interesting changes and I wanted to share them with you before implementing them:

- Rename `reusePassphrases` to `reusePin` since it's a little confusing
- Add a new option `reuseSalt` - I have 2 SSD's in my laptop, and both are encrypted using the same salt. I now have to enter it twice and it seems like more people could have a similar setup on a laptop with more than 1 (m.2/NVMe) slot. Even more common on desktops where more slots are typically available.

I don't know yet how viable it is, since `reusePassphrases` is shared with multiple Luks applications across Nix. I wonder what you think of this!
