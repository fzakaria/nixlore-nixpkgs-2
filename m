From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix-shell -A ocamlPackages.X` doesn't work if `X` contains `createFindlibDestdir = true`
Date: Fri, 07 May 2021 06:58:13 +0000
Message-ID: <121991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121991
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Any package depending on `findlib` and which sets `createFindlibDestdir = true` will trigger the following line of the setup hook:
https://github.com/NixOS/nixpkgs/blob/fc8162a69bafc6d71a53c35c6470ee57ece4c66d/pkgs/development/tools/ocaml/findlib/default.nix#L42

Unfortunately, this setup hook is also called when running `nix-shell -A`. This makes the latter unusable, even though this is one of the essential features of NIx.

If you have already built the derivation for a given package, then the directory will already be there and you won't notice the error.

**To Reproduce**

Take a derivation you have not built locally, which depends on `findlib` and sets `createFindlibDestdir = true` and run `nix-shell -A`. E.g., `nix-shell -A ocamlPackages.process`.

It fails with: `mkdir: cannot create directory ‘/nix/store/wa3qhw038klf5fqnhndgzpchvqj0awn4-ocaml4.10.2-process-0.2.1’: Read-only file system`.

**Additional context**

We initially detected this problem with @CohenCyril when working with the Coq derivation. But we are not the first ones to notice it. For instance, @vbgl mentioned the problem in 2018: https://github.com/coq/coq/pull/8602#discussion_r222996538.

I'm self-assigning because there is an easy "quick fix", which is to allow `mkdir` to fail, and I will open a PR with it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121991
