From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Sun, 19 Feb 2023 15:10:36 +0000
Message-ID: <212930.c1436013726@nixpkgs.nixlore.dev>
In-Reply-To: <212930@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#issuecomment-1436013726
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt  archive.org may be DNS blocked in some regions, and that means that Nixpkgs/NixOS is by extension not reproducible in those regions. There are at least 135 cases of non-reproducibility that can be assisted by making the network less impure by using `fetchFromBittorrent`. Go to Nixpkgs, and see how many times `archive.org` is fetched. Instead, we could be fetching the torrent that archive.org hosts for us, which will circumvent DNS blocks.

```
user: matthew 🌐 swordfish in nixpkgs
❯ grep -ri 'archive.org' | wc -l
135
```
