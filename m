From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install pkgs.plasma5Packages.kdeGear
Date: Sun, 27 Nov 2022 19:12:04 +0000
Message-ID: <203270.c1328319624@nixpkgs.nixlore.dev>
In-Reply-To: <203270@nixpkgs.nixlore.dev>
References: <203270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203270#issuecomment-1328319624
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, `pkgs.plasma5Packages.kdeGear` is not a package, but an attrSet of derivations (and the the override function).

The following should do:
```
environment.systemPackages = with pkgs; [ firefox emacs sl ] 
    ++ (with lib; filter isDerivation (attrValues pkgs.plasma5Packages.kdeGear));
```
