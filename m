From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adding a new package to nodePackages takes hours (node2nix is slow)
Date: Sun, 30 Oct 2022 14:13:19 +0000
Message-ID: <198651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198651
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A few hours ago I followed the documentation to add a new Javascript package to nixpkgs's nodePackages. Running `pkgs/development/node-packages/update.sh` to regenerate the `node-packages.nix` is currently still running after 2h30, slowly downloading things from the NPM registry.

### Steps To Reproduce
Steps to reproduce the behavior:
1. (possibly optional) Add a new Javascript package to `pkgs/development/node-packages`
2. Run `pkgs/development/node-packages/update.sh` as instructed

### Expected behavior
Adding a new package does not require several hours of waiting time. This is not good maintainer experience.

### Screenshots
n/a

### Additional context

I don't particularly have a solution here, but I have ideas:
1. Can we have something like update.sh that performs incremental only changes when adding a new package?
2. node2nix seems to issue only a single HTTP request at a time, synchronously. Parallelizing this seems like an easy win but might require talking to NPM folks to figure out quotas / rate limiting.
3. Does NPM maybe have some kind of batch API we could be using in node2nix?
4. Is there perhaps redundant work being done that could be internally cached? The node2nix usage in nixpkgs is maybe unusual in that it's looking at a forest of dependency trees, not a single one.

### Notify maintainers
cc @svanderburg who's the main node2nix author and might have other ideas

### Metadata
(irrelevant, `update.sh` runs node2nix from HEAD)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198651
