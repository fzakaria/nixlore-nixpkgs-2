From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jack,pulseaudio: fix pulse connection to jackd service
Date: Sat, 18 Jul 2020 17:09:51 +0000
Message-ID: <93431.c660512410@nixpkgs.nixlore.dev>
In-Reply-To: <93431@nixpkgs.nixlore.dev>
References: <93431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93431#issuecomment-660512410
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick workaround for current setups:

```nix
  systemd.services.jack.serviceConfig.SupplementaryGroups = [ "users" ];
  systemd.user.services.pulseaudio.environment.JACK_PROMISCUOUS_SERVER = "jackaudio";
  # sample jackd config
  services.jack = {
    jackd = {
      enable = true;
      # to force another sound card
      # extraOptions = [ "-dalsa" "-dhw:Solo" "-r44100" "-p1024" "-n2" ];
    };
  };
```

Rebuild + re-login and manually issue
```
pactl load-module module-jack-sink
pactl load-module module-jack-source
```
