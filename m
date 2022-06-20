From: "MichaelAkvo" <MichaelAkvo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keybase-gui doesn't start
Date: Mon, 20 Jun 2022 07:37:52 +0000
Message-ID: <177872.c1160085080@nixpkgs.nixlore.dev>
In-Reply-To: <177872@nixpkgs.nixlore.dev>
References: <177872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177872#issuecomment-1160085080
X-GitHub-Login: MichaelAkvo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabianhjr 

```
$ echo $XDG_SESSION_TYPE
x11
```

I believe that regardless of windowing system, the application will still be unhappy about the missing services.

After restarting, I now see the `keybase` service 

```
$ systemctl --user status keybase.service 
● keybase.service - Keybase service
     Loaded: loaded (/etc/systemd/user/keybase.service; enabled; vendor preset: enabled)
     Active: active (running) since Mon 2022-06-20 09:29:15 CEST; 3min 1s ago
```

I'm guessing the services don't have a step to reload the `systemd` daemon after installation.

Regardless, it would be great to have these services installed and run with the installation of `keybase-gui`, without having to manually find out which services a package needs in order to run. Is this a limitation of `nix` or nixOS itself? Is this just missing from the package?
