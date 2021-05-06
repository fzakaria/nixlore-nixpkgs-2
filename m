From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: Coerce all single settings values to lists
Date: Thu, 06 May 2021 00:24:10 +0000
Message-ID: <121864.c833136674@nixpkgs.nixlore.dev>
In-Reply-To: <121864@nixpkgs.nixlore.dev>
References: <121864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121864#issuecomment-833136674
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the `mkMerge` there is just a way to specify multiple definitions for the same option in the same file. Alternatively this would have the same effect:

```nix
{
  imports = [ ./a.nix ./b.nix ];
  services.unbound.enable = true;
}
```

`a.nix`:
```nix
{
  services.unbound.settings.server = {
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
  };
}
```

`b.nix`:
```nix
{
  services.unbound.settings.server = {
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
  };
}
```
