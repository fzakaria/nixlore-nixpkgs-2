From: "kquick" <kquick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetching paths from cache.nixos.org can get 'stuck'
Date: Tue, 27 Feb 2024 18:12:16 +0000
Message-ID: <160289.c1967326530@nixpkgs.nixlore.dev>
In-Reply-To: <160289@nixpkgs.nixlore.dev>
References: <160289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160289#issuecomment-1967326530
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountered a similar issue: nix operations would just hang when trying to download (the perl package in my case).  Was able to resolve with: 
```
$ systemctl stop nix-daemon.socket
$ systemctl stop nix-daemon
$ nix store gc
$ systemctl start nix-daemon.socket
$ systemctl start nix-daemon
```
plus killing all active/hung `nix` attempts.

Running `nix` 2.18.1 on `nixos` 12.11 (Tapir)
