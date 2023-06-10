From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wyoming-piper: init at 0.0.3, wyoming-faster-whisper: init at 0.0.3
Date: Sat, 10 Jun 2023 05:06:25 +0000
Message-ID: <236875.r1473312474@nixpkgs.nixlore.dev>
In-Reply-To: <236875@nixpkgs.nixlore.dev>
References: <236875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236875#pullrequestreview-1473312474
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With all the tweaks listed above and the following config, I could deploy home-assistant and the services.
```nix
    services.wyoming.piper.servers = {
      "fr" = {
        enable = true;
        voice = "fr-siwis-medium";
        uri = "tcp://0.0.0.0:10200";
        speaker = 0;
      };
    };

    services.wyoming.faster-whisper.servers = {
      "tiny-fr" = {
        enable = true;
        model = "tiny-int8";
        language = "fr";
        uri = "tcp://0.0.0.0:10300";
        device = "cpu";
      };
    };
```
