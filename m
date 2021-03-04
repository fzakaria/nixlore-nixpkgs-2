From: "xunam" <xunam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gimp plugin wavelet-sharpen replaces gimp on upgrade
Date: Thu, 04 Mar 2021 14:34:06 +0000
Message-ID: <114995.c790661180@nixpkgs.nixlore.dev>
In-Reply-To: <114995@nixpkgs.nixlore.dev>
References: <114995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114995#issuecomment-790661180
X-GitHub-Login: xunam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm all for using the declarative approach to handle user packages, and actually my current setup consists mostly in defining an environment with `buildEnv` in `~/.config/nixpkgs/config.nix` with the packages I want. However I find the stateful system of `nix-env` to be a useful middle-ground between full declarative and using `nix-shell` for short-term usage of specific packages.

As a side note, Gimp ended up installed through `nix-env` instead of `config*.nix` because of space constraints. On a system with a few gigabytes of storage allocated for `/nix/store`, upgrading a whole system with several big packages (e.g. Gimp, TeXlive, Haskell and other things) becomes a problem because you must have two versions of each present at the same time before you can switch to the new generation and garbage-collect the old one. At least, with `nix-env`, you can uninstall those, collect garbage, upgrade and then install them back without having to hack on your declarative configuration.

As for Home Manager, I admit I am reluctant to make the switch from my years-old tuned and portable home configuration as long as the first words of its documentation are a big warning on the fact that it may break things.
