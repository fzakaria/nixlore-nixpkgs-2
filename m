From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] didyoumean: init at 1.1.0
Date: Mon, 18 Apr 2022 03:34:32 +0000
Message-ID: <169146.c1101060070@nixpkgs.nixlore.dev>
In-Reply-To: <169146@nixpkgs.nixlore.dev>
References: <169146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169146#issuecomment-1101060070
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(not @evanjs but qualified to reply)
> @evanjs Thank you so much for packaging [didyoumean](https://github.com/hisbaan/didyoumean)! Would you be able to tell me the command used to install it so I can add it to the README? I'm not very familiar with NixOS.

Welcome!

NixOS != nixpkgs != nix, there is:
- Nix the tool, where [you can](https://nixos.org/manual/nix/stable/package-management/basic-package-mgmt.html) install ~~packages~~ derivations: `nix-env -iA nixpkgs.didyoumean` (once this is merged)
- nixpkgs, where we are right now; the place where Nix gets its instructions for how to build everything, where we would call this `pkgs.didyoumean` or just `didyoumean`
- NixOS, the Linux distribution based off of the former two, where we would install this by adding:
```nix
environment.systemPackages = with pkgs; [ didyoumean ];
# ..to our `configuration.nix`
```

> Also, will this pull from the git repo, or does it need to be continuously updated as new releases come out?

Continuously updated as new releases come out. @r-ryantm will sometimes automatically make PRs if nothing breaks.

-----

EDIT: I am impressed by how similar my comment is to @evanjs's 😛
