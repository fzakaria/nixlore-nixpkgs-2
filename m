From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-sachet: init at 0.3.1
Date: Sat, 10 Jul 2021 10:27:12 +0000
Message-ID: <129753.c877613961@nixpkgs.nixlore.dev>
In-Reply-To: <129753@nixpkgs.nixlore.dev>
References: <129753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129753#issuecomment-877613961
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added the module, here is the configuration to test it:

```nix
{ config, pkgs, lib, ... }:
{
  networking = {
    hostName = "sachet";
  };
  users = {
    mutableUsers = false;
    extraUsers = {
      root = {
        password = "toor";
      };
    };
  };
  services.prometheus.sachet = {
    enable = true;
    configuration = {
      providers = {
        twilio = {
          account_sid = "aCb3bbaacc554b";
          auth_token = "4736473aaabbcc66";
        };
      };
      templates = [ ./some-template.tmpl ];
      receivers = [{
        name = "pager";
        provider = "twilio";
        to = [ "+33123456789" ];
        text = "{{ template \"telegram_message\" . }}";
      }];
    };
  };
}
```

NB: you might want to either remove text and templates or copy paste a template to test it in the configuration, I've just tested the default configuration I've added to the module for consistency sake.

And here's the log shown on my testing VM:

![screenshot](https://user-images.githubusercontent.com/6375438/125159624-1334ae00-e168-11eb-935c-374a37c1b66d.png)
