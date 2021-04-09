From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: use override before overridePythonAttrs
Date: Fri, 09 Apr 2021 19:40:09 +0000
Message-ID: <118719.c816925385@nixpkgs.nixlore.dev>
In-Reply-To: <118719@nixpkgs.nixlore.dev>
References: <118719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118719#issuecomment-816925385
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, this used to work before, now it breaks. Same when I use `overridePythonAttrs`.

```
    package = (pkgs.home-assistant.override {
      extraPackages = ps: with ps; [ psycopg2 ];
    }).overrideAttrs (oldAttrs: {
      patches = [
        ./patches/brightsky.patch
        ./patches/prometheus-sensor.patch
        ./patches/prometheus-event-listener-callback.patch
      ];
      doCheck = false;
    });
```

I now get

> error: attribute 'overridePythonAttrs' missing, at /etc/nixos/nixpkgs/nixos/modules/services/misc/home-assistant.nix:58:13

How can I apply patches after this change?
