From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/unbound: Coerce all single settings values to lists
Date: Thu, 06 May 2021 00:18:55 +0000
Message-ID: <121864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121864
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Makes composability much better, as it allows mixing single values together without having to declare them as lists. This allows the following to work:

```nix
{
  services.unbound = {
    enable = true;
    settings.server = lib.mkMerge [
      {
        local-zone = ''"local." static'';
        local-zone-tag = ''"local." "local_net"'';
        local-data = [
          "router.local. IN A 10.0.0.1"
          "server.local. IN A 10.0.0.10"
        ];
        local-data-ptr = [
          "10.0.0.1 router.local."
          "10.0.0.10 server.local."
        ];
      }
      {
        local-zone = ''"foo." static'';
        local-zone-tag = ''"foo." "local_net"'';
        local-data = [
         "router.foo. IN A 10.0.0.2"
          "server.foo. IN A 10.0.0.20"
        ];
        local-data-ptr = [
          "10.0.0.2 router.foo."
          "10.0.0.20 server.foo."
        ];
      }
    ];
  };
}
```

I was motivated to improve this after @pennae and @andir had some complaints on IRC :)

The `settings` approach was introduced in #89572, ping @rissson @lovesegfault 

###### Things done

I have not tested this other than making sure that above configuration evaluates properly. I'd like to defer testing to @pennae and @andir as they are actually using this module.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121864
base-commit: 1374bfa2d39eff398147265ece138e0c3151b28d
