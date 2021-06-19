From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libvirtd: rename libvirtd group to libvirt
Date: Sat, 19 Jun 2021 11:52:52 +0000
Message-ID: <127364.c864396155@nixpkgs.nixlore.dev>
In-Reply-To: <127364@nixpkgs.nixlore.dev>
References: <127364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127364#issuecomment-864396155
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps something like this?
```nix
      extraGroups = mkOption {
        type = types.listOf types.str;
        apply =
          let
            substitutions = {
              libvirtd = builtins.trace "The libvirtd group is deprecated, use libvirt instead" "libvirt";
            };
          in builtins.map (grp: substitutions.${grp} or grp);
        default = [];
        description = "The user's auxiliary groups.";
      };
```

or this if you want to keep the old group too:
```nix
          let
            substitutions = {
              libvirtd = builtins.trace "The libvirtd group is deprecated, use libvirt instead" "libvirt";
            };

            applySubstitutions = grp: [ grp ] ++ lib.optional (substitutions?${grp}) (substitutions.${grp});

          in lib.concatMap applySubstitutions
```
