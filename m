From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
Date: Wed, 26 May 2021 09:35:11 +0000
Message-ID: <124372.c848622690@nixpkgs.nixlore.dev>
In-Reply-To: <124372@nixpkgs.nixlore.dev>
References: <124372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124372#issuecomment-848622690
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a duplicate of #124215. The issue is that #123970 added `sandbox-paths =` to `/etc/nix/nix.conf` which means that the build sandbox is completely empty and doesn't even contain /bin/sh.

If you can't rollback to a working nix-daemon, you can always just modify `/etc/nix/nix.conf` manually:
```bash
sudo sh -c 'grep -v sandbox-path /etc/nix/nix.conf > /etc/nix/nix.conf~; mv /etc/nix/nix.conf~ /etc/nix/nix.conf'
```
