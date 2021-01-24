From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: update 21.03 to 21.05
Date: Sun, 24 Jan 2021 16:41:55 +0000
Message-ID: <108899.c766391685@nixpkgs.nixlore.dev>
In-Reply-To: <108899@nixpkgs.nixlore.dev>
References: <108899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108899#issuecomment-766391685
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We need to add 21.05 there _additionally_, considering 21.03 as a past release, but I don't much about stateVersion though.
> 
> Agreed

I'm still unconvinced in those two specific cases:

* People who installed with nixos-unstable will have generated configuration.nix with 21.03 (which will never exist)
* The contract of configuration.nix is such that we shouldn't change things which will have material impact on system state
* nixos/modules/services/web-apps/nextcloud.nix:
  * If we replace 21.03 with 21.05, we'll downgrade people from nextcloud20 to nextcloud19, which is a breaking change.
  * If we do nothing, it'll "work" fine for people with either 21.03 or 21.05 in their stateVersion.
  * Doing `versionOlder stateVersion "21.03" && versionOlder stateVersion "21.05"` would be redundant and more than a little confusing. Anything older than 21.03 is obviously also going to be older than 21.05.
  * -> I've compromised and added a comment instead.
* nixos/modules/services/web-apps/hedgedoc.nix:
  * If we replace 21.03 with 21.05, we'll rename the user from "hedgedoc" back to "codimd", which is a breaking change.
  * If we do nothing, it'll work fine for people with either 21.03 or 21.05 in their stateVersion.
  * Doing `versionAtLeast config.system.stateVersion "21.03" || versionAtLeast config.system.stateVersion "21.05"` is redundant again and again super confusing. 21.05 is obviously >= 21.03.
  * -> I've compromised and added a comment instead.
