From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Organization of GNOME in nixpkgs
Date: Sat, 24 Oct 2020 19:52:34 +0000
Message-ID: <101592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101592
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
We've been moving GNOME programs out of pkgs/desktops/gnome-3 to other places (like libraries) around nixpkgs.
This was nice because it calls things from all-packages.nix so there's no `gnome3.*` attribute. But this has another issue, there's no one place to find GNOME packages. 

I would purpose that we: 
* move everything to being called top-level (so no `gnome3.*`) 
* but still organized under gnome-3.
* inherit these attributes for backwards compat under `gnome3.*`

We still need the `gnome3.*` because of we want the `updateScript` tool to work on `--argstr path gnome3`.

I plan to do a similar thing with Pantheon. Things all being in one place is really useful because there's no "tagging" system or something similar. 

What do you think @jtojnar ? I know we've been a bit confused on whether things should be moved to top-level, but I think it's the right way to go **if** things are still centrally organized in the tree. This will also give us a chance to fixup the directories in `gnome-3`, since some software has been moved around "categorically" (like World or Attic).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101592
