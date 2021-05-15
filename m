From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sat, 15 May 2021 02:05:15 +0000
Message-ID: <119132.rc632880532@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc624503862@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc624503862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r632880532
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
> @@ -0,0 +1,358 @@
> [...]
> +      ];
> +      extraPlugins = with postgresql.pkgs; [ postgis ];
> +    };
> +
> +    users.users.${user} = {
> +      description = "Mobilizon daemon user";
> +      group = group;
> +      isSystemUser = true;

Just additional context around this.
For somebody managing an instance, there will be a problem around making backups.
the mobilizon user will be able to make backups, but it won't be able to upload them anywhere using ssh. In my experience for ssh to work properly, you have to have a `.ssh` directory containing the keys you want to use.
So somebody wanting to make backups, would either have to
- make root as a superuser make the dump and upload with ssh with the root user
- make the dump with the mobilizon user, then create another user that has a .ssh directory that will make the upload to an external service.
- make another user, make is as a superuser, make the dump and upload it with ssh to an external location.

I don't have a solution for this, i'm just bringing this up.

My initial feeling is that, it might be better to make a user per service that you can login as. That way database permissions are neatly separated. Say they want to run another service that owns a db, then they can have that other user own that database and be done with it.
This has the assumption that uploading the backup to an external location will use ssh, maybe there is another way to do it and I'm just not seeing it.
One last consideration is that if they move in to a new instance, if they want to upload a dump, being able to login as that user would make it easier.
