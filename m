From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor never finishes bootstrapping in the systemd service
Date: Sun, 17 Apr 2022 00:59:21 +0000
Message-ID: <167463.c1100779960@nixpkgs.nixlore.dev>
In-Reply-To: <167463@nixpkgs.nixlore.dev>
References: <167463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167463#issuecomment-1100779960
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alright this is a minimal config that works now @wyndon 

```
  services.tor = {
    enable = true;
    settings = {
      # socksListenAddress sets 9050 by default
      # SOCKSPort = [{ port = 9050; }];
      ControlPort = [{ port = 9051; }];
    };

    client.enable = true;
  };
```
