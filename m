From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos/pam: rework of the entire module
Date: Sat, 05 Dec 2020 20:36:50 +0000
Message-ID: <105319.c739412746@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319#issuecomment-739412746
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to have a more detailed review of this tomorrow and Monday, it's a big PR! I've read through the descriptions and the proposals look sensible. I'll try and review the implementation in a bit more detail tomorrow and Monday.

Is the idea of `pam.module.foo.enableAuth` to give a single switch to enable/disable all auth-related rules for that module? There seems to be some naming inconsistency, with a few `enableAuth` and a few `enableAuthentication`, or is there a difference between these?

Perhaps renaming `security.pam.modules` to `defaults` or `defaultModules` would be a little clearer? Otherwise, it's a little confusing whether `pam.modules.foo.enable = false;` disables it globally (i.e. overriding services) or not.

I also want to discuss the use of `orderOf` - I think having a `order` key until that is merged is fine (and a good idea to keep the two PRs independent). However, I think there is an advantage to expressing rules as a partial ordering, because it keeps the intention clearer. For example, if I have 

```
modules.a.after = x: x.name == "d" || x.name == "c";
modules.b.after = x: x.name == "d";
modules.c.after = x: x.name == "d";
modules.d.after = x: false;
```

This makes the dependencies between modules clear. Whereas an ordering to achieve the same dependencies might be:

```
modules.a.order = 2500;
modules.b.order = 2000;
modules.c.order = 1500;
modules.d.order = 1000;
``` 

This defines an order that satisfies the dependencies, but doesn't make clear which parts of the relationship are important.

I'd like to see the conversations on the other PR resolved before merging this:

- [ ] Use of attrsets for PAM module arguments
- [ ] `include`/`substack` - allowing nix-defined entries (rather than just paths)
