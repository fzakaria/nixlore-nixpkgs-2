From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS-rebuild now copies entire build closure when targeting remote hosts
Date: Thu, 10 Jun 2021 18:40:27 +0000
Message-ID: <126525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126525
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if the target host gets the toplevel closure, later steps in the nixos-rebuild will always `nix-copy-closure` the `.drv` build closure over to the targetHost (which can thousands of packages larger) and is potentially unnecessary.

PR which introduced `nix-copy-closure` of the .drv: https://github.com/NixOS/nixpkgs/pull/119540

Additional Context:

For our scenario, we would `nix-copy-closure` to the machine, as the machines are usually underpowered compared our dev boxes, and our dev boxes would likely have the configurations in the store as we were iterating on the configurations. Thus it was odd that we copied the closure over and still have to copy an additional 2200 - 4000 paths, when the runtime closure already existed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126525
