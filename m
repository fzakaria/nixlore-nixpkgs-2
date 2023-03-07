From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netdata: bring RFC42 to health configuration
Date: Tue, 07 Mar 2023 21:59:54 +0000
Message-ID: <220047.c1458931673@nixpkgs.nixlore.dev>
In-Reply-To: <220047@nixpkgs.nixlore.dev>
References: <220047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220047#issuecomment-1458931673
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This correct configuration?
```
  services.netdata.health = {
    "custom_ipmi" = {
      on = "impi.events";
      class = "Utilization";
      type = "System";
      component = "IPMI";
      calc = "$events";
      units = "events";
      every = "5m";
      warn = "this > 100";
      delay = "up 5m down 15m multiplier 1.5 max 1h";
      every = "5m";
      info = "number of events in the IPMI System Event Log (SEL)";
      to = "sysadmin";
    };
  };
```
Error:
```
error: attribute 'every' already defined at /etc/nixos/configuration.nix:23:7

       at /etc/nixos/configuration.nix:26:7:

           25|       delay = "up 5m down 15m multiplier 1.5 max 1h";
           26|       every = "5m";
             |       ^
           27|       info = "number of events in the IPMI System Event Log (SEL)";
```
