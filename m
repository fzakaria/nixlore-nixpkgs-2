From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinc: Add `notify` option to make the systemd service of type "notify"
Date: Mon, 01 Nov 2021 16:58:19 +0000
Message-ID: <144118.c956406822@nixpkgs.nixlore.dev>
In-Reply-To: <144118@nixpkgs.nixlore.dev>
References: <144118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144118#issuecomment-956406822
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, the issue I referred to in the issue description seems to have been addressed in systemd:

> ```nix
>         ${pkgs.systemd}/bin/systemd-notify --ready
>         # Have to sleep here because systemd cannot act on notify messages
>         # if the sending process (this script) has exited;
>         # see section `NotifyAccess=` from
>         #   https://www.freedesktop.org/software/systemd/man/systemd.service.html
>         # Of course this is racy, but 100ms should be enough for
>         # systemd to process the notification.
>         sleep 0.1
> ```

The new feature and default in `systemd-notify` (`--no-block` to turn it off) added in https://github.com/systemd/systemd/commit/4f07ddfa9bc2242eaa6c288a15b8bce4e4383931 seems to address exactly that.

So this should be enough now:

```nix
{
    environment.etc."tinc-${cfg.vpnNetworkName}-tincUp" = mkIf cfg.enable {
      target = "tinc/${cfg.vpnNetworkName}/tinc-up";
      # Note $INTERFACE is a magic tinc keyword.
      text = ''
        #!/usr/bin/env sh
        ${pkgs.nettools}/bin/ifconfig $INTERFACE ${cfg.vpnIPAddress} netmask 255.255.0.0
        ${pkgs.systemd}/bin/systemd-notify --ready
      '';
      mode = "0555";
    };
}
```
