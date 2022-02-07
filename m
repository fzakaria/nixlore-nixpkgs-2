From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Merge pull request #155048 from mweinelt/python2-must-die"
Date: Mon, 07 Feb 2022 01:47:04 +0000
Message-ID: <157959.c1030991933@nixpkgs.nixlore.dev>
In-Reply-To: <157959@nixpkgs.nixlore.dev>
References: <157959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157959#issuecomment-1030991933
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The target of removal was `pygtk`. A good message would state something like `%s depends on pygtk, which is slated for removal by 20yy-mm-dd.`. I'm not sure if it's possible to do in some form of automatic manner.

I don't think this could be done generically. From the nix perspective, it's just evaluating thunks. We would need something like `builtins.unsafeGetTopLevelDrv` in order for nix to go back up the stack and inspect which entrypoint eventually included the direct or transitive dependency.

The other thing is that we would need some way to differentiate what should be an origin point.  Building a nixos toplevel configuration is just a derivation, but it's not really  meaningful to have "nixos-configuration-.... depends on python2".  However,
if we were able to do the entire stack, then that would be meaningful:
```
  Warning attempting to build nixos-configuration-21.11.87923048 because:
     nixos-configuration-21.11.87923048  requires lilyterm
     lilyterm requires vte
     vte requires python2
    python2 is slated for removal, please attempt to remedy this.
```

```
# deprecated-packages.nix
let
  deprecationStatement = drv: lib.warn "${drv} depends on ${builtins.unsafeGetTopLevelDrv.name}, which is deprecated";
  deprecatedPackages = [
    ....
   ];
 in
 prev: final: mapAttrs deprecationStatement deprecatedPackages
 ```

I could also be complete wrong. cc @edolstra
