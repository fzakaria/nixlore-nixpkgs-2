From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-fallback-paths.nix: Create an update script
Date: Thu, 01 Jun 2023 21:21:04 +0000
Message-ID: <235463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235463
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is an update script for the `nix-fallback-paths.nix` file, which I would've liked for #233439. While effectively the same also exists in the [Nix release script](https://github.com/NixOS/nix/blob/27f82ef4a8fc589738ef06040dad5c0e214f97aa/maintainers/upload-release.pl#L203-L218), that script can only be run by @edolstra and also shouldn't be in the Nix source in the first place, since it updates something for Nixpkgs.

One thing I am not sure about is how the Hydra evaluation ID to get the Nix store paths from should be determined. It _should_ match the Hydra evaluation used for the Nix release pushed to http://releases.nixos.org/?prefix=nix, but the Hydra evaluation ID is not exposed from there.

Alternatively, we could get the Nix store paths directly from http://releases.nixos.org/?prefix=nix without going through the Hydra evaluation ID, but the binary blobs seem to be detached from their original store paths, so that's also not doable.  

Ping @NixOS/nix-team 

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

###### Things done

- [x] Run the script, testing it manually, updating the `nix-fallback-paths.nix` file
- [ ] Document the code and how to run it
- [ ] Add a CI check to ensure that the fallback paths are always for the same version as the current `nix` attribute

---
GitHub: https://github.com/NixOS/nixpkgs/pull/235463
base-commit: c7a93fd9a4a03c58740836604e4ff340861bab68
