From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbittorrent: extending path to include Python3 for default functionality
Date: Sat, 19 Dec 2020 17:00:33 +0000
Message-ID: <106735.r555954699@nixpkgs.nixlore.dev>
In-Reply-To: <106735@nixpkgs.nixlore.dev>
References: <106735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106735#pullrequestreview-555954699
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The first two commits look good, I tested the search function and it worked as expected. The last commit looks a bit odd to me:

```
[pbb@onyx:~/proj/nixpkgs]$ tree result/
result
├── bin
│  └── qbittorrent
└── share
   ├── applications
   │  └── org.qbittorrent.qBittorrent.desktop
   ├── icons
   [...]
   ├── metainfo
   │  └── org.qbittorrent.qBittorrent.appdata.xml
   └── pixmaps
      └── qbittorrent.png

[pbb@onyx:~/proj/nixpkgs]$ tree result-dev/
result-dev
└── nix-support
   └── propagated-build-inputs

[pbb@onyx:~/proj/nixpkgs]$ tree result-bin/
result-bin
└── share
   └── man
      └── man1
         └── qbittorrent.1.gz

[pbb@onyx:~/proj/nixpkgs]$
```

But only the `bin` output would be installed to a profile, so no binary or .desktop file would be available.

Maybe you can move the last commit to its own PR so we can merge the rest.
