From: "abhillman" <abhillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: Document "Hacking" in CONTRIBUTING.md
Date: Sun, 08 Jan 2023 08:15:41 +0000
Message-ID: <209635.c1374753850@nixpkgs.nixlore.dev>
In-Reply-To: <209635@nixpkgs.nixlore.dev>
References: <209635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209635#issuecomment-1374753850
X-GitHub-Login: abhillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per @jtojnar, a much more ideal workaround than changing the code is the following:
```bash
nix-shell -p 'with (import <nixpkgs> {}); pkgs.ocamlPackages.callPackage ./default.nix {}'
```
That is: in this example, using the respective `callPackage` implementation for a group of derivations (e.g. `ocamlPackages` in the above case). https://github.com/NixOS/nixpkgs/issues/172061#issuecomment-1374752560

---

This is the sort of thing I'm thinking could be especially useful in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md.
