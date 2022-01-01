From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document interaction between `initialPassword` and `initialHashedPassword`
Date: Sat, 01 Jan 2022 16:40:51 +0000
Message-ID: <153083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153083
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docs of [`initialPassword`](https://search.nixos.org/options?channel=21.11&show=users.users.%3Cname%3E.initialPassword&from=0&size=50&sort=relevance&type=packages&query=initialPassword) / [`initialHashedPassword`](https://search.nixos.org/options?channel=21.11&show=users.users.%3Cname%3E.initialHashedPassword&from=0&size=50&sort=relevance&type=packages&query=initialHashedPassword) are written as if they didn't know the other option existed.

* [ ] The docs should explain how they interact, and which one wins if both are set.
  * From an initial read over the code; both are mingled into `users-groups.json` [here](https://github.com/NixOS/nixpkgs/blob/8a053bc2255659c5ca52706b9e12e76a8f50dbdd/nixos/modules/config/users-groups.nix#L416-L423) and then a Perl script [`update-users-groups.pl`](https://github.com/NixOS/nixpkgs/blob/8a053bc2255659c5ca52706b9e12e76a8f50dbdd/nixos/modules/config/users-groups.nix#L572) runs, which seems to prefer `initialPassword` over `initialHashedPassword` [here](https://github.com/NixOS/nixpkgs/blob/8a053bc2255659c5ca52706b9e12e76a8f50dbdd/nixos/modules/config/update-users-groups.pl#L218-L222), without a comment on why this order makes sense or is preferred.
  * They were originally introduced simultaneously by @edolstra in https://github.com/NixOS/nixpkgs/commit/1b53a3fcb7d6f1f31c4178131d8dff2177c81060
* [ ] The docs should mention the ability to set the password to `"!"`, as was once documented e.g. [here](https://github.com/NixOS/nixpkgs/commit/0b92ad02c87b9eff8dbc45cc4221289d737d29a6) and [still appears possible](https://github.com/NixOS/nixpkgs/blob/8a053bc2255659c5ca52706b9e12e76a8f50dbdd/nixos/modules/config/users-groups.nix#L16-L23). It should be explained whether thta's exactly the same as setting it to `null`, or whether there are differences.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153083
