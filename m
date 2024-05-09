From: "patmuk" <patmuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Thu, 09 May 2024 12:02:10 +0000
Message-ID: <243448.c2102530544@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2102530544
X-GitHub-Login: patmuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, sorry, I distracted a bit from the original issue.
The original issue, as pointed out in https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-1646873577, is that a cache directory of flutter is written into the nix store and thus it cannot be written to.
A fix would be to refer (symlink?) to a local folder instead.
For Android compilation it is not used, but for iOS compilation Flutter uses this temp directory.

I used a workaround recommended from @brokenpylons: Have a mkShell in a flake download and install Flutter locally, not using the nix package. Using mkShellNoCC made this workaround work - but it is not a solution to the original issue.

I am not deep enough into nix, but I believe it might not be that hard to create a local cash directory for flutter when nix-installing it?
