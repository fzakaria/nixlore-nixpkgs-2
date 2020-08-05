From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wpa_supplicant: add configFile option
Date: Wed, 05 Aug 2020 20:45:52 +0000
Message-ID: <94473.c669498291@nixpkgs.nixlore.dev>
In-Reply-To: <94473@nixpkgs.nixlore.dev>
References: <94473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94473#issuecomment-669498291
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module (and also your change unfortunately) seem to be attempts to work around the merging behavior of the module system that can end up in unintuitive situations (for instance if `configFile` and e.g. `networks` is declared, a "conflicting options"-error will be thrown with your change). Instead, I'd prefer an approach like this:

* `wpa_supplicant.service` always uses `/etc/wpa_supplicant.conf` (or sth. similar) by default.
* The default config file is declared like this in the module:

   ``` nix
   {
     environment.etc."wpa_supplicant.conf".text = ''
       # code to generate `wpa_supplicant.conf`
     '';
   }
   ```
* Now you can override the config file on your own e.g. like this:

  ``` nix
  { lib, ... }: {
    environment.etc."wpa_supplicant.conf" = lib.mkForce { source = /path/to/your/wpa_supplicant.conf; };
  }
  ```
