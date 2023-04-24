From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tarball job on Hydra eats too much RAM
Date: Mon, 24 Apr 2023 12:05:47 +0000
Message-ID: <227945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227945
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Background
The `tarball` job (e.g. [in this jobset](https://hydra.nixos.org/job/nixpkgs/trunk/tarball); [code](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/make-tarball.nix)) does various evaluation checks on nixpkgs by calling nix.

It's two derivations (linearized) using just single thread (maybe except nix's GC).  However, some steps require huge amount of RAM, which causes practical issues, also frequently on current hydra.nixos.org.

#### RAM consumed now
🥇  `checking eval-release.nix` step is far the worst, max. around 36 GiB, as measured by `time` package+command.

🥈  `generating packages.json` step gets around 18 GiB.

Others use around 10 GiB or less, which seems... bearable.

#### Running in practice
Given enough RAM, the build takes 2x 10-15 minutes (roughly).  If not, result depends on your machine.  The current builders on hydra.nixos.org usually manage to keep CPUs relatively busy with other work, but jobs that "touch lots of RAM or disk" can get slowed down extremely due to (un)swapping and time out &ndash; mainly the `tarball` jobs themselves but not exclusively.

- - -
I believe that strict evaluation checks are nice to have, even as blocker for channels, so I'd prefer to preserve at least similar level of strictness.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227945
