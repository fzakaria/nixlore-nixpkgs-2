From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild build --flake` and `nixos-rebuild build --flake .` produce different results
Date: Sun, 25 Oct 2020 19:59:49 +0000
Message-ID: <101648.c716203165@nixpkgs.nixlore.dev>
In-Reply-To: <101648@nixpkgs.nixlore.dev>
References: <101648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101648#issuecomment-716203165
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(edit: thanks for moving the Issue)

from that script:

```
# Use /etc/nixos/flake.nix if it exists. It can be a symlink to the
# actual flake.
if [[ -z $flake && -e /etc/nixos/flake.nix ]]; then
    flake="$(dirname "$(readlink -f /etc/nixos/flake.nix)")"
fi
```

That makes me think it should've gone ahead and used the flake.nix that was in `/etc/nixos` ? But from what I pasted, it didn't?
