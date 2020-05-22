From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Replace command-not-found with nix-index
Date: Fri, 22 May 2020 08:02:48 +0000
Message-ID: <88590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88590
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our command-not-found depends on channels, which is soon replaced by flakes and no longer contain the sqlite database. An alternative could be to ship [nix-index](https://github.com/bennofs/nix-index) which has a [similar functionality](https://github.com/bennofs/nix-index#usage-as-a-command-not-found-replacement). However its index is comparable large (27mb). As an alternative we could split of all filenames in `./bin` into its own database and ship it independently. As an experiment I exported this sqlite database to csv and than compressed it with bzip2. The result is 273.5K large. Users than can unlock the whole feature set of `nix-index` by generating their own index.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88590
