From: "andrewcrook" <andrewcrook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: name collision in input Nix expressions, skipping '/Users/wu/.nix-defexpr/channels_root/nixpkgs'
Date: Fri, 28 Apr 2023 10:48:08 +0000
Message-ID: <136136.c1527376543@nixpkgs.nixlore.dev>
In-Reply-To: <136136@nixpkgs.nixlore.dev>
References: <136136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136136#issuecomment-1527376543
X-GitHub-Login: andrewcrook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been getting the same.
I removed the the channel from root _which fixed the issue_
symbolic links I get
```
lrwxr-xr-x    1 andrew  staff    46 27 Apr 19:04 channels -> /nix/var/nix/profiles/per-user/andrew/channels
lrwxr-xr-x    1 andrew  staff    44 25 Apr 20:02 channels_root -> /nix/var/nix/profiles/per-user/root/channels
```
```
> nix-shell -p nix-info --run "nix-info -m" 
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.4.0, macOS 13.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(andrew): `"darwin, home-manager-22.11.tar.gz, nixpkgs-22.11-darwin"`
 - channels(root): `""`
 - nixpkgs: `/Users/andrew/.nix-defexpr/channels/nixpkgs`
```
> Isn't the issue that both channels and channels_root point to the same file?

I don't know why there is a name collision.
But I would have thought there would be a situation users could have their own subscribed channels the same or have different or perhaps I have missed something?

yet again, flakes (which I use) are pure so `<nixpkgs> <darwin> <home-manager>` shouldn’t work from what I understand hence why you define them in each flake. correct?

I think my system should have everything under ` channels(root)`

yet` /var/root/.nix-channels` still contains
```
https://github.com/LnL7/nix-darwin/archive/master.tar.gz darwin
https://github.com/nix-community/home-manager/archive/release-22.11.tar.gz home-manager
https://nixos.org/channels/nixpkgs-22.11-darwin nixpkgs
```
confusing
