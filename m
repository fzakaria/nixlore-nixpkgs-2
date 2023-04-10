From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextDNS activate
Date: Mon, 10 Apr 2023 20:25:08 +0000
Message-ID: <225634.c1502277124@nixpkgs.nixlore.dev>
In-Reply-To: <225634@nixpkgs.nixlore.dev>
References: <225634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225634#issuecomment-1502277124
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the sake of completeness, I just run the command via systemd at boot.

```console
systemd.services.nextdns-activate = {
    script = ''
      /run/current-system/sw/bin/nextdns activate
    '';
    after = [ "nextdns.service" ];
    wantedBy = [ "multi-user.target" ];
  };
```

It has solved the issue for me (so far).
