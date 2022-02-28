From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Mon, 28 Feb 2022 13:16:34 +0000
Message-ID: <162063.c1054246777@nixpkgs.nixlore.dev>
In-Reply-To: <162063@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#issuecomment-1054246777
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I like the idea of structured configuration through a settings option and I think you have done a good job of that here. I think we need an escape hatch, though. Clearly the way you have written an escape hatch is causing you some trouble - you have tried very hard to be accommodating and I applaud you for that.

Well, I went to some troubles to preserve compatibility for people using the current `services.logrotate` module -- as of these patches it should be almost 100% compatible. The only thing I can think of is there is no guarantee `logrotate.extraConfig` will be written after the default missingok/notifempty rules, but since we have no ordering there isn't much that can be done about it right now...

My plan would be to just add a few warnings for when the deprecated settings are used, and then after 22.05 is out remove the deprecated stuff to give people some time to migrate and eventually give feedback if something has become hard to do.
(I appreciate there are very few users in-tree so it is tempting to just call it a day but logrotate is a fairly important component for many services so I believe quite a few people use it. A quick github search doesn't turn out as many results as I was thinking it would, but still quite a few. First few: https://github.com/OPNA2608/nixos-config/blob/e6904d2602b41fa56b565f182bbae625a912b3ab/profiles/logrotate.nix
https://github.com/Baughn/machine-config/blob/0ecd3ca178c7f3e84776463de0262155e6aba8e8/modules/logrotate.nix
https://github.com/binarin/nixos-config/blob/f61929e12a41d14c75365ff42ed35dbd3002951d/modules/squid.nix
https://github.com/maxxll/nixos_rep/blob/f159463365974acb0a228a89173be4958dff4c5f/nix/logical.nix
https://github.com/shitikovkirill/NixConfDevServer/blob/3bdb2c1da7ecc02163d617a0431c928eb47a2396/system/default.nix
...)


> In my opinion, though, we should go hard or go home: add a configFile option so the user can opt out of everything and provide their own text file for config. The format is simple yet quirky enough that I think this is a good idea. As an added bonus you don't have to feel guilty about keeping backwards compatibility for a release.

It's always possible to do this by overriding the service's start statement, but I see no reason not to make it easier like mysql -- happy to add this whatever we end up doing, making things easy to override is always good.



I think at this point we might all benefit from taking a step back and discuss what kind of interface we want, instead of rushing something in. How about the following plan in a few more steps, but less pressure:
 - reducing closure size is important, so for a v1 just take mailutils off the package, search the resulting config from a textual occurrence of the word 'mail' and slap the option. This can be done pretty quickly and merged within the next few days so as not to bother @ius more than we have to. I'd like to keep the discussions we've had here so would open this in a new PR; I don't think anyone would have a problem with that.
 -  take more time to define what kind of interface we'd like for the New Logrotate Module. After discussing with @Izorkin I can be convinced global settings ordering would be neat, so instead of a "paths" bag of config blocks, we could have a "settings" bag of config blocks that could be paths or not. Something like the following:
```
 services.logrotate.settings = {
    header = {
       missingok = true;
       priority = 1;
    };
    wtmp = {
      paths = "/var/log/wtmp";
      frequency = "monthly";
      rotate = 1;
      create = "0660 root ${groups.utmp.name}";
      # (default priority = 1000)
    };
    # settings with priority > 1100 should have different global options
    custom_options = {
       dateext = true;
       priority = 1100;
    };
    # some paths with priority 1500 > 1100
    something_else = {
      paths = [ "/var/log/foo" "/var/log/bar" ];
      frequency = "daily";
      rotate = 20;
      priority = 1500;
    };
  };
```

Or maybe it makes more sense to keep these in two separate attrsets for type verification/defaults?
Either way, compat could then just be mapping in the old attributes to the new ones with a few adjustments, and the line generation function wouldn't have to worry about it anymore. This would be easy to check for deprecation warning, easy to remove later, and not bother whatever new plans of new syntax -- it's much cleaner than trying to fit everything into the current options like I've currently done, and we can start fresh with the new type without all the default values we currently have if they turn out to be a problem.
It'll temporary be a bit more code because we'll basically be defining fresh new types, but if it's well separated and cleaned up in ~6months I think that'd for the best.

What do you think?
