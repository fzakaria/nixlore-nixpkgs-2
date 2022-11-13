From: "nekoniaow" <nekoniaow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: name collision in input Nix expressions, skipping '/Users/wu/.nix-defexpr/channels_root/nixpkgs'
Date: Sun, 13 Nov 2022 21:30:34 +0000
Message-ID: <136136.c1312827257@nixpkgs.nixlore.dev>
In-Reply-To: <136136@nixpkgs.nixlore.dev>
References: <136136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136136#issuecomment-1312827257
X-GitHub-Login: nekoniaow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to be having the same problem however none of the above mentioned solutions work.

Note that this happened after my first installation (months ago, so long forgotten), so there seems to be something in the installation process which allowed this to happen, I do not recall doing anything that was not part of the installation instructions.

Context:
```
$ nix-env -qaP 'dummysearch'
warning: name collision in input Nix expressions, skipping '/Users/laurent/.nix-defexpr/channels_root/nixpkgs'
suggestion: remove 'nixpkgs' from either the root channels or the user channels
error: selector 'dummysearch' matches no derivations

$ nix-channel --list

$ sudo -i nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin aa.bb.c, macOS xx.yy.z`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(laurent): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

$ nix-channel --remove nixpkgs
warning: selector 'nixpkgs' matched no installed derivations

$ ls -l ~/.nix-defexpr/
total 0
lrwxr-xr-x  1 root     staff  44 21 Oct  2020 channels -> /nix/var/nix/profiles/per-user/root/channels
lrwxr-xr-x  1 laurent  staff  44 23 Aug  2019 channels_root -> /nix/var/nix/profiles/per-user/root/channels
```

Isn't the issue that both `channels` and `channels_root` point to the same file?

I suppose I could correct this manually by deleting `channels` but I am hesitant to mess with those files manually.
