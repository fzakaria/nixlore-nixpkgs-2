From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 22.05 Feature Freeze
Date: Mon, 02 May 2022 08:20:58 +0000
Message-ID: <167025.c1114610896@nixpkgs.nixlore.dev>
In-Reply-To: <167025@nixpkgs.nixlore.dev>
References: <167025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167025#issuecomment-1114610896
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seconding the "strange «not a git repo» error", since a while I need my rebuild process has to look like this to work:

  * run `nix build .#nixosConfigurations.host.config.system.build.toplevel` (it fails when `.git` is absent),
  * move `.git` folder away,
  * run `sudo nixos-rebuild boot  --flake.#host` (it fails when `.git is present`),
  * move `.git` folder back.

Specifically, the errors look like this:
```console
# When `.git` is present
jaen@host:/path/to/my/config/flake $ nix build .#nixosConfigurations.host.config.system.build.toplevel
error: '/path/to/my/config/flake' is not a Git repository

       … while fetching the input 'git+file:///path/to/my/config/flake'

# When `.git` is absent
jaen@host:/path/to/my/config/flake <some-branch> $ sudo nixos-rebuild boot --flake .#host --show-trace
[sudo] password for jaen:
warning: Not a git repository. Use --no-index to compare two paths outside a working tree
usage: git diff --no-index [<options>] <path> <path>

# A screenful of `git diff` help text follows

error: program 'git' failed with exit code 129

       … while fetching the input 'git+file:///path/to/my/config/flake'
```I don't think I'm doing anything out of ordinary in my config flake. The issue is pretty annoying for me, but in the end manageable – for someone new to NixOS it's just gonna scare them away if that's their first upgrade experience.
