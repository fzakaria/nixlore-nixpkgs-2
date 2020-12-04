From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Fri, 04 Dec 2020 19:49:14 +0000
Message-ID: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
If the user wants to `rollback` to any of the system generations but the last, this is currently not easily doable (see #24374).
In order to unify the interface with `nix-env` a bit more, I propose to add a flag ``nixos-rebuild --generation` to easily go to a specific generation.

I had an issue, where I didn't notice a package breaking ~10 generations ago and while fixing it, I had to go back and forth multiple times. Since I didn't know about
```sh
sudo nix-env --switch-generation 12345 -p /nix/var/nix/profiles/system
sudo /nix/var/nix/profiles/system/bin/switch-to-configuration switch
```
I repeated the rollback `n` times.

This implementation would make it possible to run
```sh
sudo nixos-rebuild switch --generation 12345
```

###### Maintainers
@nbp added `--rollback`
@worldofpeace did the last edits
And I guess @edolstra ?

###### Things done

- [x] Tested manually on local system
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105910
base-commit: a8b418a82fa934447565f690e5c99155368221a8
