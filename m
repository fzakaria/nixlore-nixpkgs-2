From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/user-groups: fix environment.profiles using parameter expansion
Date: Fri, 13 Oct 2023 01:58:22 +0000
Message-ID: <260764.c1760651507@nixpkgs.nixlore.dev>
In-Reply-To: <260764@nixpkgs.nixlore.dev>
References: <260764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260764#issuecomment-1760651507
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ printenv NIX_PROFILES
> /run/current-system/sw /nix/var/nix/profiles/default /etc/profiles/per-user/gerg /home/gerg/.local/state/nix/profile /nix/profile /home/gerg/.nix-profile
> ```
> 
> this implementation of the fix will not work as it sets the invalid path `/nix/profile`, digging into how env vars are set currently to try and figure this out

The path is invalid, but it does works because the remaining paths will be tried. The same applies to `$USER/.nix-profile` still being present. If there is a solution that doesn't have an invalid path that would be better though.
