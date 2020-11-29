From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/pam: use structured settings for PAM configuration
Date: Sun, 29 Nov 2020 16:34:40 +0000
Message-ID: <105098.c735420856@nixpkgs.nixlore.dev>
In-Reply-To: <105098@nixpkgs.nixlore.dev>
References: <105098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105098#issuecomment-735420856
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm interested to see what you come up with, the downside to using `orderOf` is that it makes it difficult to refer to existing rules (so I can't add an argument to an existing rule added by say the LDAP module). Having named rule-sets with priorities would allow this, so perhaps that's a better approach? Like this:
> 
> ```
> services.pam.foo.entries = {
>   # This attr-name is semantically meaningful, it sets the module type
>   auth = {
>     # This attr-name is ignored
>     ldapRules = {
>       entry = { ...; }; # Can use include/substack for multiple rules in a block
>       priority = 100;
>     };
>   };
> };
> ```

I just included the `priority` (or `order` as I named it) inside the entry. So in my implementation, your example would look like this:

```
security.pam.services.foo = {
  auth = {
    ldap = {
      # control, path, ...
      order = 100;
    };
  };
};
```

> I think combined with the include/substack support I just added, this could be promising?

I think include and substack should just be another control type, without enforcing anything. What if someone wants to do:

```
# This could come from any number of sources and doesn't have to be defined in NixOS configuration
environment.etc."pam.d/example".text = "wathever";

security.pam.services.myService = {
  auth = {
    myEntry = {
      control = "include";
      path = "example";
      order = 42;
    };
  };
};
```
