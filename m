From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild build --flake` and `nixos-rebuild build --flake .` produce different results
Date: Sun, 25 Oct 2020 13:16:30 +0000
Message-ID: <101648.c716146699@nixpkgs.nixlore.dev>
In-Reply-To: <101648@nixpkgs.nixlore.dev>
References: <101648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101648#issuecomment-716146699
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I move the issue because it's related to how the nixos-rebuild.sh script is implemented. The issue is that `--flake` takes an extra argument:
https://github.com/NixOS/nixpkgs/blob/cc254086523b5337dd57a850928860e650ea8e3a/nixos/modules/installer/tools/nixos-rebuild.sh#L107 
If the value is empty, it changes the logic below.
