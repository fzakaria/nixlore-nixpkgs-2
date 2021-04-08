From: "dpausp" <dpausp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Built system may be garbage-collected during nixos-rebuild switch run
Date: Thu, 08 Apr 2021 11:21:58 +0000
Message-ID: <118804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118804
X-GitHub-Login: dpausp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When not using the flake, there's a chance that the system that was built by `nixos-rebuild switch` gets garbage-collected before the system profile is updated.

The build step in [nixos-rebuild.sh](https://github.com/NixOS/nixpkgs/blob/5db7e33f1d642852764ce0f756b98cff09cad23f/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L419) produces no out link, so it can be garbage-collected:

`pathToConfig="$(nixBuild '<nixpkgs/nixos>' --no-out-link -A system "${extraBuildFlags[@]}")"`

Cannot happen in the flake case, there's an out link in the temp dir:
```
outLink=$tmpDir/result
nix "${flakeFlags[@]}" build "$flake#$flakeAttr.config.system.build.toplevel" \
  "${extraBuildFlags[@]}" "${lockFlags[@]}" --out-link $outLink
pathToConfig="$(readlink -f $outLink)"
```
I noticed this with our (Flying Circus) custom management script that works like nixos-rebuild switch but had a longer delay between building and registering the new system. We also have automatic garbage-collection which happened at the same time once and nuked the new system... I also saw this happen with the original nixos-rebuild.sh (with an added delay after the build).

I'm going to provide a PR that uses the temporary out link as in the flake case. I haven't yet looked at the case when target and build host differ because we don't use that.

cc @ctheune who is also interested in this

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118804
