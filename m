From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reference to undefined variable in systemd-boot
Date: Tue, 04 Jan 2022 21:12:24 +0000
Message-ID: <153362.c1005173998@nixpkgs.nixlore.dev>
In-Reply-To: <153362@nixpkgs.nixlore.dev>
References: <153362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153362#issuecomment-1005173998
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same thing happened here; somehow, perplexingly, the store path for `gvfs` ended up in `/nix/var/nix/profiles/` as a system link. I don't know if this was the cause, but that occurred after running `sudo nixos-rebuild switch` while in the `/run/current-system/sw/share/gvfs/mounts` directory. Possibly, there is a root cause in `nixos-rebuild` where it detects an incorrect root dir.

In my case, removing the offending profile symlink solved the issue.
