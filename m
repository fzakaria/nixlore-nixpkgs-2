From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pipewire 0.3.67 + big module cleanup
Date: Wed, 22 Mar 2023 19:11:10 +0000
Message-ID: <220332.c1480119470@nixpkgs.nixlore.dev>
In-Reply-To: <220332@nixpkgs.nixlore.dev>
References: <220332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220332#issuecomment-1480119470
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! I think I was misled by the warning message. Bellow config did the trick:

```nix
  environment.etc."pipewire/pipewire-pulse.conf.d/pulse-for-all.conf".text = ''
    pulse.properties = {
      # the addresses this server listens on
      server.address = [
        # default:
        "unix:native"
        # extension:
        "unix:/tmp/pulse-for-all"
      ]
    }
  '';
```
