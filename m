From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/user-groups: Add to $NIX_PROFILES paths
Date: Tue, 04 Jul 2023 16:46:30 +0000
Message-ID: <241518.c1620528900@nixpkgs.nixlore.dev>
In-Reply-To: <241518@nixpkgs.nixlore.dev>
References: <241518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241518#issuecomment-1620528900
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still works with `$XDG_STATE_HOME` having spaces in it

```console
$ printenv NIX_PROFILES
/run/current-system/sw /nix/var/nix/profiles/default /etc/profiles/per-user/gerg /home/gerg/local/state space/nix/profile /home/gerg/.nix-profile
$ hello
hello: command not found
$ nix profile install nixpkgs#hello
$ hello
Hello, world!
$ which hello
/home/gerg/local/state space/nix/profile/bin/hello
~ $                    
```
