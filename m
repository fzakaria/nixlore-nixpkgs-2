From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sun, 16 May 2021 01:20:40 +0000
Message-ID: <119132.rc633025904@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc624503862@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc624503862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r633025904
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

Thanks a lot for the reply!

The problem I have with SSH, is that even though this allows a -i option to specify your private key, is that there is no way to specify the public key. It always assumes that your public key is living under `private_key.pub`. I haven't found a way to make ssh work for a user that doesn't have a `.ssh` directory under their home. Maybe that is just me though.

I didn't consider FTP, that might be the way.

| That way database permissions are neatly separated
Basically what I was saying is that if you don't do the backup with the service user that you have created, you have a need for a superuser (postgres or any other name you choose). It's the same thing with uploading a dump, you can do it from a superuser. It's not bad per se, but it forces you to manage a password on the superuser.

Just to try to summerize. The way you see it is
- Have a superuser (postgres or other) that will do the initial dump.
- For the backup script, this would be executed by a superuser that has a .ssh directory and that can upload the backup externally.

Let me check further on FTP!
