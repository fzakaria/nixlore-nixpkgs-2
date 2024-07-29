From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GSConnect requires manual iptables configuration to work
Date: Mon, 29 Jul 2024 23:18:42 +0000
Message-ID: <116388.c2257169355@nixpkgs.nixlore.dev>
In-Reply-To: <116388@nixpkgs.nixlore.dev>
References: <116388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116388#issuecomment-2257169355
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only marginally relevant, but since this is the only NixOS issue on search engine frontpages when searching for "gsconnect nixos", let me just post the fix for anyone having this problem in the future:

Add this to your configuration.nix (or wherever you're pulling your config from)
```
programs.kdeconnect = {
  enable = true;
  package = pkgs.gnomeExtensions.gsconnect;
};
```
Make sure that the GSconnect extension isn't already imperatively installed by the user, before doing a `nixos-rebuild` or GSconnect won't work until you manually uninstall it, then reboot. You might also need to logout.
