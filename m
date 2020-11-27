From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/pam: use structured settings for PAM configuration
Date: Fri, 27 Nov 2020 01:19:26 +0000
Message-ID: <105098.c734525087@nixpkgs.nixlore.dev>
In-Reply-To: <105098@nixpkgs.nixlore.dev>
References: <105098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105098#issuecomment-734525087
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ping @Rudi9719 @flokli who were part of the original discussion

I think this is already a huge step forward, i.e. we now have some structure for entries! Though I'm not too fond of the structure used (a list) to store those entries.

I would have imagined something like this:

```
security.pam.services.whatever = {
  auth = {
    "pam_unix.so" = {
      control = "required";
      extraArgs = [ "whatever" ];
    };
  };

  account = {
    /* ... */
  };

  password = {
    /* ... */
  };

  session = {
    /* ... */
  };
};
```
But this stops working when you want to use the same module several times, like `pam_succeed_if.so` to validate several conditions.
Also, overriding orders in a list is hard. For instance, if the default in `nixpkgs` is 
```
# Let's put all of those in the session module, for the sake of the example
[
  { path = "pam_unix.so"; control = "required"; }
  { path = "pam_krb5.so"; control = "sufficient"; }
]
```
But I want to change that to invert the order, for whatever reason, how would I go about it? Overriding order in sets is easy, as we just have to change an `order` attribute to the required value, without having to rewrite the whole pam logic as we would have to for lists.

A solution to that would be to use sets like this:
```
  auth = {
    "unix" = {
      path = "pam_unix.so";
      control = "required";
      order = 10;
      extraArgs = [ "whatever" ];
    };
    "krb5" = {
      path = "pam_krb5.so";
      control = "sufficient";
      order = 20;
    };
  };
```
and then we could do something like `security.pam.services.login.auth.krb5.order = 5;` to easily change to order in which the modules get rendered to pam's config. I don't feel good neither bad with having an attribute name we just discard and that is only used for identifying the rule you want to change, but it is an idea and maybe a solution.
