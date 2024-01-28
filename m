From: "krostar" <krostar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build a nixosConfigurations vm on darwin host
Date: Sun, 28 Jan 2024 23:55:52 +0000
Message-ID: <254065.c1913766485@nixpkgs.nixlore.dev>
In-Reply-To: <254065@nixpkgs.nixlore.dev>
References: <254065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254065#issuecomment-1913766485
X-GitHub-Login: krostar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

I just tried, and I don't have this issue anymore (with the exact same flake.lock as provided above I am able to run the command provided above without error).

Probably related to this, during today's test I realized that nix is going through a builder (the one I'm using comes from nix-darwin `nix.linux-builder.enable = true`) to build the vm described in the flake, and the builder vm running today on my host certainly received some updates since the time I opened this issue, which could explain why its working now with the exact same flake.lock. I guess this indicate the issue is not directly related to nixpkgs.

If you are using the same builder as me through nix-darwin, maybe the solution is just to upgrade it.
The version I'm using is the following:
```
      "locked": {
        "lastModified": 1705915768,
        "narHash": "sha256-+Jlz8OAqkOwJlioac9wtpsCnjgGYUhvLpgJR/5tP9po=",
        "owner": "lnl7",
        "repo": "nix-darwin",
        "rev": "1e706ef323de76236eb183d7784f3bd57255ec0b",
        "type": "github"
      },
      "original": {
        "owner": "lnl7",
        "ref": "master",
        "repo": "nix-darwin",
        "type": "github"
      }
```

Since the issue is fixed for me, I'll close the issue, feel free to re-open it again if the idea above does not work for you!
