From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Fri, 04 Aug 2023 16:15:41 +0000
Message-ID: <246923.c1665867631@nixpkgs.nixlore.dev>
In-Reply-To: <246923@nixpkgs.nixlore.dev>
References: <246923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923#issuecomment-1665867631
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A problem that I see with your approach is that there is no way to set man path via the configuration file now

After digging into the previous approach which does make sense, I found something really troublesome. It's unreasonable to directly call `/run/current-system/sw` (Not only it's not a `config.environment.currentSystem` blahblah), because that's not the only place a manpage can appear. So I end up with this:

```nix
etc."man.conf".text = lib.concatStringsSep "\n" (
        (lib.concatMap
          (
            (path: map (profile: "${profile}/${path}")) config.environment.profiles
          )
          cfg.manPath)
      );
```
It looks better, but `environment.profiles` is actually this: `[ "$HOME/.nix-profile" "/etc/profiles/per-user/$USER" "/nix/var/nix/profiles/default" "/run/current-system/sw" ]`. And sadly, nix.conf can't parse environment variables in it this way. So we'll end up with some non-NixOS approach, which doesn't make sense at all and can't fit into our configuration.
