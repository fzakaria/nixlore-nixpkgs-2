From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd service execution environment lacks nix-shell
Date: Sun, 13 Jun 2021 05:42:31 +0000
Message-ID: <126723.c860157009@nixpkgs.nixlore.dev>
In-Reply-To: <126723@nixpkgs.nixlore.dev>
References: <126723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126723#issuecomment-860157009
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @kirelagin . It's hidden in the middle of the report but I did try the `path` solution:

If I modify the configuration to add `path = [ pkgs.nix ];` to the service configuration, `nix-shell` is found but another issue occurs:
```test.sh[31435]: error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:13```
I now added `NIX_PATH` in `environment`:
```
    environment = {
      NIX_PATH = "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos";
    };
```
and it works. I assumed manually putting more things into the environment was going to be a rabbit hole of dependencies and the wrong way to do it, but it looks like `path` and `environment` are sufficient.

To any future readers - to get `nix-shell` to work in a systemd unit, add these to `systemd.services.<name>`:
```
    path = [ pkgs.nix ];
    environment = {
      NIX_PATH = "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos";
    };
```
Closing, thanks again @kirelagin.
