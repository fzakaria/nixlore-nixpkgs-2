From: "denizevrenci" <denizevrenci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Install script tries to create users with existing IDs
Date: Wed, 09 Mar 2022 16:39:17 +0000
Message-ID: <163471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163471
X-GitHub-Login: denizevrenci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install script tries to create 32 users with IDs from 30001 to 30032. But some of these UIDs are already taken before and the script does not try to use a different UID, instead, it terminates with error.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a user with ID 30001
2. Run the install script `sh <(curl -L https://nixos.org/nix/install) --daemon`

### Expected behavior
Expect the script to assign a different UID automatically or ask the user to pick one in case the UID exists.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
~~> Setting up the build user nixbld15

---- sudo execution ------------------------------------------------------------
I am executing:

    $ sudo useradd --home-dir /var/empty --comment Nix build user 15 --gid 30000 --groups nixbld --no-user-group --system --shell /sbin/nologin --uid 30015 --password ! nixbld15

Creating the Nix build user, nixbld15

useradd: UID 30015 is not unique

---- oh no! --------------------------------------------------------------------
Jeeze, something went wrong. If you can take all the output and open
an issue, we'd love to fix the problem so nobody else has this issue.

:(

We'd love to help if you need it.

You can open an issue at https://github.com/nixos/nix/issues

Or feel free to contact the team:
 - Matrix: #nix:nixos.org
 - IRC: in #nixos on irc.libera.chat
 - twitter: @nixos_org
 - forum: https://discourse.nixos.org
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163471
