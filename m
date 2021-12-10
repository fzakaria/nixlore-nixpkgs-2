From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_PATH not set after upgrade to 21.11 / 2.4 (single-user installation on ArchLinux)
Date: Fri, 10 Dec 2021 19:00:09 +0000
Message-ID: <149791.c991219523@nixpkgs.nixlore.dev>
In-Reply-To: <149791@nixpkgs.nixlore.dev>
References: <149791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149791#issuecomment-991219523
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happened due to changes in `~/.nix-profile/etc/profile.d/nix.sh`, see https://github.com/NixOS/nix/commit/ec9dd9a5aeb9b7fca170d86b8906ffac7e5ef057 and https://github.com/NixOS/nix/blob/master/scripts/nix-profile.sh.in.

As a workaround you can set NIX_PATH like that:
```bash
export NIX_PATH=${NIX_PATH:+$NIX_PATH:}$HOME/.nix-defexpr/channels
```

Ping @edolstra because you introduced the change. Maybe there is a better why to work with nix 2.4 and a channel setup.
