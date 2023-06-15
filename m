From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: exit status 1 nixos-rebuild fails
Date: Thu, 15 Jun 2023 05:41:39 +0000
Message-ID: <223579.c1592401234@nixpkgs.nixlore.dev>
In-Reply-To: <223579@nixpkgs.nixlore.dev>
References: <223579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223579#issuecomment-1592401234
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected systemd this time and got https://github.com/systemd/systemd-stable/commit/bd80fd7e5621f1b07e789725d9f8813c37e8571c as the first bad commit. You need to `git cherry-pick -m 1 9a72e98f02` in order to `nix build` systemd at that commit.

@pedohorse What filesystems are you using? I don't really understand the systemd commit, but I'm using ZFS on root, and I wonder if this has something to do with that.
