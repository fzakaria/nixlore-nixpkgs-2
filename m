From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `systemctl --user` is broken in tests
Date: Fri, 29 Jul 2022 12:22:16 +0000
Message-ID: <183629.c1199214141@nixpkgs.nixlore.dev>
In-Reply-To: <183629@nixpkgs.nixlore.dev>
References: <183629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183629#issuecomment-1199214141
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 Thanks for the input! I think it's possible to make this work using lingering without anything graphical.
This gives me access to the user D-Bus:
```
system.activationScripts = {
      enableLingering = ''
        # remove all existing lingering users
        rm -rf /var/lib/systemd/linger
        mkdir -p /var/lib/systemd/linger
        # enable for the subset of declared users
        touch /var/lib/systemd/linger/repro
      '';
    };
```
It would be great if this could be a nixos option. 

The service still cannot be started because it cannot be found, however. I'm still trying to figure that out.
