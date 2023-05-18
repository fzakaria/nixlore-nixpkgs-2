From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `syncthing-init` broke suddenly because failure to connect to 127.0.0.1:8483
Date: Thu, 18 May 2023 19:35:30 +0000
Message-ID: <232679.c1553551174@nixpkgs.nixlore.dev>
In-Reply-To: <232679@nixpkgs.nixlore.dev>
References: <232679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232679#issuecomment-1553551174
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you check if the following also fails for you?

```
sudo env RUNTIME_DIRECTORY=$(mktemp -d) $(systemctl cat syncthing-init.service | nix run nixpkgs#initool -- g - Service ExecStart --value-only)
```

I just updated my system using `nixos-rebuild test` and I did experience the issue after the first `nixos-rebuild test`, which also updated and triggered a restart of `syncthing.service`. However I tried to play a bit with the dash script that `syncthing-init` runs, and then I reverted it back and `syncthing-init.service` didn't fail (I ran `nixos-rebuild test` again) - it seems to be because `syncthing.service` was already running.

Did you try to simply restart `syncthing.service`? Or test if the issue persists after reboots?
