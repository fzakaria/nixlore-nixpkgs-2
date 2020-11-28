From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/pam: use structured settings for PAM configuration
Date: Sat, 28 Nov 2020 23:31:13 +0000
Message-ID: <105098.c735304696@nixpkgs.nixlore.dev>
In-Reply-To: <105098@nixpkgs.nixlore.dev>
References: <105098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105098#issuecomment-735304696
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just so you know @kwohlfahrt, I started building something with orderOf on top of your PR. Will probably take another day before I have something to show.

Oops, sorry for the merge conflicts :P

I'm interested to see what you come up with, the downside to using `orderOf` is that it makes it difficult to refer to existing rules (so I can't add an argument to an existing rule added by say the LDAP module). Having named rule-sets with priorities would allow this, so perhaps that's a better approach? Like this:

```
services.pam.foo.entries = {
  # This attr-name is semantically meaningful, it sets the module type
  auth = {
    # This attr-name is ignored
    ldapRules = {
      entry = { ...; }; # Can use include/substack for multiple rules in a block
      priority = 100;
    };
  };
};
```

I think combined with the include/substack support I just added, this could be promising?
