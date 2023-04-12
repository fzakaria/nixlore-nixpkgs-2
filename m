From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] picosnitch: init at 0.12.0
Date: Wed, 12 Apr 2023 23:34:01 +0000
Message-ID: <220761.rc1164760894@nixpkgs.nixlore.dev>
In-Reply-To: <220761.patch.acfed6422498@nixpkgs.nixlore.dev>
References: <220761@nixpkgs.nixlore.dev> <220761.patch.acfed6422498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220761#discussion_r1164760894
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/picosnitch.nix b/nixos/modules/services/networking/picosnitch.nix
> @@ -0,0 +1,26 @@
> [...]
> +      description = "picosnitch";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "simple";
> +        Restart = "always";
> +        RestartSec = 5;
> +        ExecStart = "${pkgs.picosnitch}/bin/picosnitch start-no-daemon";
> +        PIDFile = "/run/picosnitch.pid";

```suggestion
        PIDFile = "/run/picosnitch/picosnitch.pid";
```
nixos usually puts them into their own directory
