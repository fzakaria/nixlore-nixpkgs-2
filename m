From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Thu, 07 Dec 2023 10:46:14 +0000
Message-ID: <243169.c1845112598@nixpkgs.nixlore.dev>
In-Reply-To: <243169@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#issuecomment-1845112598
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @2xsaiko I wrote earlier that moving the format generation to it's own file wasn't really necessary for this PR, but after having looked deeper into the manpages, I think we should do it anyway.

This looks really good! I think this is definitely worth doing, especially since additionally security.ipa also uses this format.

> - Moved all includes and modules to the top of the config file, as specified in https://linux.die.net/man/5/krb5.conf

It just says they must occur at the beginning of a line, as far as I can see. And I feel like I've seen example files where there was an include at the bottom when I originally wrote this. Not sure if it makes a difference either way though where you put them.

Also, what do you think about removing the inner attrset for the actual config and instead using freeformType in the submodule to flatten the structure? I feel like these are going to be very rarely used so I kinda don't like having the additional nested set just for these.

As far as I know there's no [modules] section or any of the others, so it wouldn't conflict.

```nix
let
  section = attrsOf ...;
in submodule {
  freeformType = section;
  options = {
    includes = mkOption { ... };
    includedirs = mkOption { ... };
    modules = mkOption { ... };
  };
}
```

I didn't know about this when I wrote this module, maybe I would have then used it in the first place to add includes and modules support :^)
