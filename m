From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] implement fscrypt for PAM
Date: Thu, 11 Feb 2021 18:15:16 +0000
Message-ID: <101604.c777689879@nixpkgs.nixlore.dev>
In-Reply-To: <101604@nixpkgs.nixlore.dev>
References: <101604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101604#issuecomment-777689879
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you please help us with this? I don't know who is qualified to review this.

In general I'd try to ping the users that contributed the most (or recently) to the file you're changing (listed [here](https://github.com/NixOS/nixpkgs/blob/36a3b9d6b1316bc612a639ccfa85f66519bcd0ca/nixos/modules/security/pam.nix) or via `git shortlog -sne nixos/modules/security/pam.nix`) and other active Nixpkgs reviewers (e.g. ping 1-4 potential reviewers and if there's no response withing a few days repeat that proces).
(Unfortunately the details are a bit more complicated... :o I guess we really should better document this process somewhere.)

I can try to review and help with the `fscrypt` stuff but I'm not comfortable merging this without another reviewer approving it.

> Stragely the package is not experimental in other OSes.

Yeah, the name is pretty non-standard (this is my mistake because IIRC I packaged it pretty early and at that time there where some rough edges and I didn't want anyone to accidentally loose their data without knowing the risks).

> The currently used approach to enable fscrypt seems OK to me. It fits with the rest in pam.nix.

Ok, I'll have a closer look at it.

> Moving to specific modules is a larger task so shouldn't we fit to the current approach until there is a volunteer to do a refactoring?

This PR would of course only have to "move" the fscrypt part into a specific module (if that's possible without much effort). But maybe it's also fine in `pam.nix`.
(I'll try to give this a proper review but it might have to wait until tomorrow or even the weekend. Thanks for your fast response though!)
