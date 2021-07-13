From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapraid: init
Date: Tue, 13 Jul 2021 19:01:20 +0000
Message-ID: <127245.rc669033089@nixpkgs.nixlore.dev>
In-Reply-To: <127245.patch.145a3d084af9@nixpkgs.nixlore.dev>
References: <127245@nixpkgs.nixlore.dev> <127245.patch.145a3d084af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127245#discussion_r669033089
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/snapraid.nix b/nixos/modules/tasks/snapraid.nix
> @@ -0,0 +1,231 @@
> [...]
> +          timerConfig = { OnCalendar = sync.interval; };
> +        };
> +        snapraid-sync = {
> +          description = "SnapRAID sync timer";
> +          wantedBy = [ "timers.target" ];
> +          timerConfig = { OnCalendar = sync.interval; };
> +        };
> +      };

You could use `systemd.services.<name>.startAt` instead of explicitly specifying the timers here.

https://search.nixos.org/options?channel=21.05&show=systemd.services.%3Cname%3E.startAt&from=0&size=50&sort=relevance&query=systemd.services.%3Cname%3E
