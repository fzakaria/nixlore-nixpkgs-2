From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-channel: only try to remove the nix-channel binary if it exists
Date: Mon, 24 Jul 2023 06:42:37 +0000
Message-ID: <245038.c1647306661@nixpkgs.nixlore.dev>
In-Reply-To: <245038@nixpkgs.nixlore.dev>
References: <245038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245038#issuecomment-1647306661
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> > This binary is not necessarily present though, for instance when `system.disableInstallerTools` is true.
> 
> I've looked at the code and I see no reason why a normal nix package wouldn't be present in `environment.systemPackages` if that option is set. Also the removal code is only present when `config.nix.enable == true`. Are you sure this is the mechanism that leads to such an error?

Indeed, when I tested this pr, the error came from the fact that the user environment does not contain anything from `nix`, since that is installed system wide.
