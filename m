From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Mon, 05 Apr 2021 09:15:44 +0000
Message-ID: <113244.rc606998266@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.609d7f3706b2@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.609d7f3706b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r606998266
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/todo.nix b/nixos/modules/services/misc/sourcehut/todo.nix
> @@ -0,0 +1,150 @@
> [...]
> +          bindsTo = [ "postgresql.service" ];
> +          wantedBy = [ "multi-user.target" ];
> +
> +          description = "todo.sr.ht website service";
> +
> +          script = "${cfg.python}/bin/gunicorn ${drv.pname}.app:app -b ${cfg.address}:${toString port}";
> +        };
> +

```suggestion

       todosrht-lmtp = {
         after = [ "postgresql.service" "network.target" ];
         bindsTo = [ "postgresql.service" ];
         wantedBy = [ "multi-user.target" ];

         description = "todo.sr.ht process service";
         serviceConfig = {
           Type = "simple";
           User = user;
           Restart = "always";
         };

         script = "${cfg.python}/bin/todosrht-lmtp";
       };

```

We need to add a socket service for todosrht as well. Otherwise issue reporting via email won't work. I've tested this locally.
