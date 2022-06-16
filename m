From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PackageKit remounts /nix/store rw
Date: Thu, 16 Jun 2022 22:52:26 +0000
Message-ID: <177946.c1158238349@nixpkgs.nixlore.dev>
In-Reply-To: <177946@nixpkgs.nixlore.dev>
References: <177946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177946#issuecomment-1158238349
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started looking at what units get started when you start `graphical.target`, and found a suspiciously named one `packagekit.service`. https://www.freedesktop.org/software/PackageKit/pk-intro.html

Adding `systemd.services.packagekit.enable = false;` to my config has stopped it from remounting the store `rw`.
