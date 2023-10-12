From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc-container: Why is "LoadCredential=" overwritten
Date: Thu, 12 Oct 2023 12:53:58 +0000
Message-ID: <260670.c1759558419@nixpkgs.nixlore.dev>
In-Reply-To: <260670@nixpkgs.nixlore.dev>
References: <260670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260670#issuecomment-1759558419
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in the associated comment, this override file comes directly from upstream distrobuilder. "Why" would need to be directed to them, but it's not clear from the initial implementation upstream the actual reason. https://github.com/lxc/distrobuilder/pull/501

The merging for this override happens at that systemd level. I've not tried personally to turn it back on.

Are you saying you have success using systemd credentials in an LXC container?
Is it a nested or privileged container?
Did you have to implement the following?

```nix
    boot.specialFileSystems = {
      "/run".options = ["shared"];
    };
  };
```
