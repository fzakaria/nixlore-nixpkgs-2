From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Housekeeping: Improve blockchain stuff organization and consistency
Date: Sun, 15 Nov 2020 10:32:42 +0000
Message-ID: <103890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103890
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to clean up our blockchain packages and modules a bit.

There's a number of small issues which make production level deployments somewhat harder to deal with. This effort would mostly be in reorganizing the actual layout of the derivations in the package tree, and on the modules.

This issue is intended to serve as a living cleanup tracker and will be updated with actionable items during the cleanup process as well as due to any discussions below.

Some of the key issues I intend to tackle are:

1. Better organization of the blockchain packages - `rippled` is floating on its own in `pkgs/servers`, most of the others are in `pkgs/applications/blockchains`
2. Of the stuff in `pkgs/applications/blockchains`, some is in bare derivations at the top level, some are in folders, and it's all mixed together with non-nodes such as electrum (a wallet, not a node)
3. Some of the stuff is far out of date, either because there are issues with building the updates (such as zcash) or because things have changed upstream with no active maintainers here (parity rebranding to openethereum for the ETH client, etc)
4. The modules are in varying states of completeness - Bitcoin is in pretty good shape, especially with the new named instances update, but many others don't reflect the current configuration set, or have very little configuration available. It would be good to have some consistency here, such as named instances for all nodes, more complete module configuration surface, and removal of deprecated options.
5. We're missing many newer nodes such as Algorand - I have derivations for many of these which we use internally (I work at an exchange), and will be upstreaming them

I'm also happy to take over maintainership of many of the unmaintained packages, as well as do all of the above as cleanup and housekeeping.

Would be interested in hearing any other proposals or objections

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103890
