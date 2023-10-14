From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: inadyn
Date: Sat, 14 Oct 2023 12:44:57 +0000
Message-ID: <242330.c1762885115@nixpkgs.nixlore.dev>
In-Reply-To: <242330@nixpkgs.nixlore.dev>
References: <242330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242330#issuecomment-1762885115
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, here's a config to use namecheap:

```nix
  services.inadyn = {
    enable = true;
    # controls how often your IP is checked, should be a format a systemd timer will understand
    interval = "*-*-* *:*:00";
    # these settings map 1:1 to those in inadyn.conf, check inadyn.conf (5)
    settings = {
      allow-ipv6 = false;
      forced-update = 60;
      custom."namecheap" = {
        # you can use include to keep your auth info in a seperate file and manage it with e.g. sops-nix
        include     = ./auth.txt;
        ddns-server = "dynamicdns.park-your-domain.com";
        ddns-path   = "/update?domain=%u&password=%p&host=%h&ip=%i";
        hostname    = [ "@" "*" ];
      };
    };
    # alternatively to settings, just speify a full config file
    # configFile = ./your/existing/inadyn.conf;
  };
```
