From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-collect-garbage -d fails when the disk is full (disk is out of free space)
Date: Tue, 18 Jun 2024 02:51:09 +0000
Message-ID: <107688.c2174856027@nixpkgs.nixlore.dev>
In-Reply-To: <107688@nixpkgs.nixlore.dev>
References: <107688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107688#issuecomment-2174856027
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this as well, I have `/nix` mounted on a separate partition. My fix was deleting the logs hanging around:
```
rm -r /nix/var/log/nix/drvs/*
```
This freed up enough space for me to then run a nix-collect-garbage.

Another option (if your nix store is mounted at `/`) is to clear up journalctl logs:
```
journalctl --vacuum-time=2d
```
