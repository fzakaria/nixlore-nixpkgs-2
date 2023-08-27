From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grafana-10.1.0.linux-amd64.tar.gz: hash changed
Date: Sun, 27 Aug 2023 12:53:22 +0000
Message-ID: <251713.c1694661273@nixpkgs.nixlore.dev>
In-Reply-To: <251713@nixpkgs.nixlore.dev>
References: <251713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251713#issuecomment-1694661273
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporary workaround until the fix is merged:
```nix
    services.grafana = {
      package = (pkgs.grafana.override {
        buildGoModule = args: pkgs.buildGoModule (args // {
          srcStatic = pkgs.fetchurl {
            url = "https://dl.grafana.com/oss/release/grafana-10.1.0.linux-amd64.tar.gz";
            hash = "sha256-QFRahjDyL7BNikK2cCsFLfu4/odDbkCxplf6f7yCezE=";
          };
        });
      });

```
