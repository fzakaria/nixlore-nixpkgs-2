From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OVE-20221017-0001: PolyMC appears to be compromised
Date: Mon, 17 Oct 2022 19:53:15 +0000
Message-ID: <196460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196460
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a developing situation involving polymc, the package is potentially compromised.

PolyMC relies on meta files retrieved from `meta.polymc.org` to determine what jars (the java executable file format) to download when launching mod packs. Due to this online feature, it is not safe to continue using old versions of PolyMC if the maintainer has been compromised as these meta files could be updated to download a malicious jar.

Here is an example of one of the meta files [org.quiltmc.quilt-loader/0.17.5-beta.9.json](https://github.com/PolyMC/meta-polymc/blob/669011a9ff599f3080e569f8a8e643d0b7c6e654/org.quiltmc.quilt-loader/0.17.5-beta.9.json). This file does not appear to be malicious, it is just here to demonstrate how the meta system works and why this is a problem.

Situation started with this commit <https://github.com/PolyMC/PolyMC/commit/ccf282593dcdbe189c99b81b8bc90cb203aed3ee> and the owner dropping all other maintainers from the repo.

I do not know for sure whether this is an account hack or "just" drama / the owner going rogue, figured it's best to open this to track the situation. In either case a maintainer suddenly removing access from all other maintainers is a bad sign.

---

See also:

* [OVE-20221017-0001: PolyMC appears to be compromised](https://xeiaso.net/blog/OVE-20221017-0001)
* [PolyMC compromised apparently according to essential mod devs](https://old.reddit.com/r/feedthebeast/comments/y6kfty/polymc_compromised_apparently_according_to/)
* [Modrinth Discord Announcement about Compromise](https://discord.com/channels/734077874708938864/734084055225597973/1031649111159623711) - requires joining [Modrinth server](https://discord.gg/modrinth-734077874708938864) to view

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196460
