From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Tue, 15 Aug 2023 17:55:13 +0000
Message-ID: <248972.r1579103535@nixpkgs.nixlore.dev>
In-Reply-To: <248972@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#pullrequestreview-1579103535
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you take a look at https://github.com/OPNA2608/nixpkgs/commit/e38e23b35a44694508c78073c83afb7c3d1f4764 / 
[0001-coolercontrol-Refactor.patch.txt](https://github.com/NixOS/nixpkgs/files/12346968/0001-coolercontrol-Refactor.patch.txt)? I've applied some improvements there to avoid a big wall of code suggestions - commit description describes the main changes. If you'd prefer me to annotate them all here then I can do that as well.

For the systemd system services to work, users will need to add the two daemon derivations to `systemd.packages` in their config. This could also be done in a module so it only requires one option to be flicked on… but I remember seeing complaints awhile ago about modules that are too basic, dunno if there was ever a consensus on that.

Regarding the commit title so automation correctly picks up that there are 3 packages it should test… I'm not sure what's the correct way. I don't see i.e. `eclipses` doing it any differently, so it's prolly fine… Will just manually kick off test builds on CI I guess.

---

I'm currently maintaining our `gkraken` package which has been deprecated in favour of your software. Feel free to add my name to the `maintainers` entry if you're open to co-maintaining these Nix packages. :slightly_smiling_face:
