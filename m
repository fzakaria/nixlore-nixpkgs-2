From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: configuration-common.nix -> overrides.nix
Date: Wed, 19 May 2021 09:26:10 +0000
Message-ID: <123647.c843920878@nixpkgs.nixlore.dev>
In-Reply-To: <123647@nixpkgs.nixlore.dev>
References: <123647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123647#issuecomment-843920878
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a weak argument against this:
When you wanna find all overrides and config entries concerning a package and you `grep <package-name>` your results will be garbled by the hackage-packages file where packages are mentioned very often. But when you use `grep <package-name> configuration-*` you search through all relevant files. These renames would drop this invariant.

Also, if we rename configuration-common we also need a consistent new name for all other configuration-*.nix files.

To be honest, I am not sold on the harmonizing filenames between language package sets. I would be onboard if the renaming is obviously more explicit and intuitive. Putting something like "generated" in the hackage-packages.nix filename sounds smart.
