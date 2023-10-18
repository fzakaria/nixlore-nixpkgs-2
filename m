From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-lock-handler: init with corresponding package at 2.4.2
Date: Wed, 18 Oct 2023 15:08:31 +0000
Message-ID: <259196.rc1364056584@nixpkgs.nixlore.dev>
In-Reply-To: <259196@nixpkgs.nixlore.dev>
References: <259196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259196#discussion_r1364056584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/systemd-lock-handler/default.md b/nixos/modules/services/system/systemd-lock-handler/default.md
> @@ -0,0 +1,41 @@
> [...]
> +      Type = "forking";
> +      # ... and swaylock will fork only after it has locked the screen.
> +      ExecStart = "${pkgs.lib.getExe pkgs.swaylock} -f";
> +      # If swaylock crashes, always restart it immediately:
> +      Restart = "on-failure";
> +      RestartSec = 0;
> +    };
> +  };

```suggestion
  systemd.user.services.swaylock = {
    description = "Screen locker for Wayland";
    documentation = [ "man:swaylock(1)" ];

    # If swaylock exits cleanly, unlock the session:
    onSuccess = [ "unlock.target" ];

    # When lock.target is stopped, stops this too:
    partOf = [ "lock.target" ];

    # Delay lock.target until this service is ready:
    before = [ "lock.target" ];
    wantedBy = [ "lock.target" ];

    serviceConfig = {
      # systemd will consider this service started when swaylock forks...
      Type = "forking";

      # ... and swaylock will fork only after it has locked the screen.
      ExecStart = "${lib.getExe pkgs.swaylock} -f";

      # If swaylock crashes, always restart it immediately:
      Restart = "on-failure";
      RestartSec = 0;
    };
  };
```
otherwise this is really hard to read and follow especially when the explanations are inline
