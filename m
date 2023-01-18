From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ydotool: init module
Date: Wed, 18 Jan 2023 22:07:06 +0000
Message-ID: <107210.rc1080609440@nixpkgs.nixlore.dev>
In-Reply-To: <107210.patch.45e0256b06e6@nixpkgs.nixlore.dev>
References: <107210@nixpkgs.nixlore.dev> <107210.patch.45e0256b06e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107210#discussion_r1080609440
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/ydotool.nix b/nixos/modules/services/desktops/ydotool.nix
> @@ -0,0 +1,27 @@
> [...]
> +    systemd.user.services.ydotool = {
> +      description = "Ydotool daemon";
> +      path = with pkgs; [ ydotool ];
> +      serviceConfig = {
> +        ExecStart = "${pkgs.ydotool}/bin/ydotoold";
> +        Restart = "on-failure";
> +      };
> +      wantedBy = [ "default.target" ];

```suggestion
      wantedBy = [ "multi-user.target" ];
```
services are almost always put under multi-user.target.
