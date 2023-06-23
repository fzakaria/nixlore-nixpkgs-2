From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Fri, 23 Jun 2023 17:27:09 +0000
Message-ID: <212930.c1604597627@nixpkgs.nixlore.dev>
In-Reply-To: <212930@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#issuecomment-1604597627
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs Torrents tend to be quite large, and I don't think we should use the tmpfs by default for this reason. The tmpfs is usually quite small, a lot smaller than actual available RAM thanks to `RuntimeDirectorySize` in Systemd only using a percentage of the available memory.
