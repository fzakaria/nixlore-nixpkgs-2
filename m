From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python-3.10-qtile-0.22.1
Date: Tue, 26 Sep 2023 08:03:05 +0000
Message-ID: <252769.c1735031625@nixpkgs.nixlore.dev>
In-Reply-To: <252769@nixpkgs.nixlore.dev>
References: <252769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252769#issuecomment-1735031625
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @arjan-s , in [#252769 (comment)](https://github.com/NixOS/nixpkgs/issues/252769#issuecomment-1704972913) you say that the problem comes from another package that was updated and broke the current release of qtile. I don't wand to be rude and maybe I don't understand fully the problem but isn't the core promise of nix (and nixos) to enable devs to **pin** dependencies and package them **with** their application?

In theory, you're right about being able to pin dependencies. But that isn't how nixpkgs works. Packages usually have a single version available at any point in time in nixpkgs, and those can be updated independently, breaking other packages in the process. PR submitters should account for that and make sure their PRs don't break other packages, but this isn't always done fully or sometimes isn't even possible without building every single package in nixpkgs.

Pinning dependencies can be easily done **outside** nixpkgs though. In your local repo you could define your own overlays or packages in which you force for instance `cairocffi` and `xcffib` to a specific version. Or you could pin `qtile` to a specific revision from their master repo. And if you would be the dev of qtile, you could indeed publish your own flake.nix that pins all dependencies to known working versions.

> I think basing my whole system on unstable packages was a mistake in the first place and I should expect these problems but a dependency problem just feels weird.

Basing a system on `nixos-unstable` is a choice that everyone can make, but can be annoying sometimes. In my case, I have regular (every 1 to 2 weeks) evaluation or build failures that make me unable to update my systems. But those build time failures are really one of nixos's strengths, because those failures don't make their way into my live system. Run time failures happen almost never, so even on nixos-unstable my systems are always rock solid.

Regarding build failures like this, I think there are essentially 3 choices:
- Fix it locally, either by mixing in packages from stable, pinning dependencies/versions or by applying some patch. Note that you need at least some nix skills to be able to do this
- Wait for someone else to fix it and don't update your system in the mean time
- Switch to the latest stable release
