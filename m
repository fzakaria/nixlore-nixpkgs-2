From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: Lomiri (Unity8) desktop environment
Date: Sun, 26 Feb 2023 11:58:40 +0000
Message-ID: <99090.c1445342496@nixpkgs.nixlore.dev>
In-Reply-To: <99090@nixpkgs.nixlore.dev>
References: <99090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99090#issuecomment-1445342496
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As latest as it can get, most of the packages are using tags from 1-2 weeks ago (and I'm bumping them as I notice new tags being made [though I should prolly add update scripts to all of these packages at some point to automate that]): [`lomiri 0.1.2`](https://gitlab.com/ubports/development/core/lomiri/-/tags/0.1.2). I'm not sure, but I assume upstream's current UT 20.04 efforts will be using the same / similar versions. [Their package upstreaming to Debian for the upcoming Debian Bookworm release certainly does](https://qa.debian.org/developer.php?login=team%2Bubports%40tracker.debian.org).

The main thing differentiating it from UT is that their transition from Mir 1.x & mirclient to Mir 2.x & miroil has been delayed to UT 22.04, so we'll be pulling in some WIP patches to jump ahead to Mir 2.x - same as the Debian packaging. I had Mir 1.x *kind-of* working on my desktop, but it wouldn't run on my laptop (where in the mean time, I've grown quite accustomed to the in-between Miriway WM on Mir 2.x). It seemed not worth the extra headache, especially considering that the patches are good enough that Debian folks have accepted them for the packaging there.

My plan right now is to
1. iron out some leftover problems as I notice them, package stuff as needed, likely add some tiny NixOS-specific customisations to the logo & default wallpaper like Manjaro & postmarketOS; until this stuff works more or less like it does on Debian
2. go back and fix up all the individual packages where I've been lazy on the first go (get tests working if possible, meta details)
3. rebase on master to check if anything's broken / been made obsolete since I started this
4. tidy up the commit order
5. start upstreaming stuff :checkered_flag:

I'm fairly determined to pull through with the packaging this time, considering the progress I've made so far. Haven't really put much thought into what we'll need in terms of maintenance & management in Nixpkgs though. Taking a look at what i.e. Pantheon does: prolly a [Lomiri maintainer team](https://github.com/NixOS/nixpkgs/blob/41657484f4aa506e1121a3ece6564494cd9e2982/maintainers/team-list.nix#L578-L589) and [our own `lomiri.*` scope](https://github.com/NixOS/nixpkgs/blob/41657484f4aa506e1121a3ece6564494cd9e2982/pkgs/desktops/pantheon/default.nix)? Dunno if that should include [UBports' `click`](https://click.readthedocs.io/en/latest/index.html) to save it from a naming conflict with the unrelated-but-already-packaged [`click` Kubernetes CLI](https://github.com/databricks/click).

If anyone would like to organise & maintain this stuff with me, feel free to reach out so we can discuss this stuff. I'm mainly on Discord & on the official-unofficial Nix/NixOS server, but I can join on Matrix if necessary and try to use that more frequently :sweat_smile:.

All indicators pretty much working now, and replaced the default wallpaper with one from `nixos-artwork` that seemed quite fitting colour-wise… :wink:
![screenshot20230226_124956536](https://user-images.githubusercontent.com/23431373/221408802-3249edf1-80d2-4162-9df5-863a2b443da5.png)
