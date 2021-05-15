From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sat, 15 May 2021 18:41:31 +0000
Message-ID: <119132.rc632992567@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc624503862@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc624503862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r632992567
X-GitHub-Login: minijackson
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

If you are concerned about backups, you can also use the `services.postgresqlBackup` in Mobilizon's case. You could also use the `-i` option of `ssh` / `scp`, and every backup solution that can use SSH that I know of allows you to specify the path to a SSH key one way or another (for example, with rsync you can do `rsync -e "ssh -i /path/to/key" ...`).

> My initial feeling is that, it might be better to make a user per service that you can login as.

I would strongly advise against that, I distinctly remember one of my teacher getting hacked precisely because someone could log as a user that should not have had a login shell / password.

> That way database permissions are neatly separated

I'm afraid I don't follow. Whether a user has a login shell and a password shouldn't change anything permission-wise with Postgresql, or am I missing something? I definitely agree that one generally should configure a user for each service, though.

> This has the assumption that uploading the backup to an external location will use ssh, maybe there is another way to do it and I'm just not seeing it.

I don't think SSH is the only way of uploading backups, I could see FTP being the standard way of doing backup in a company with a secure network environment and a somewhat old infrastructure. The way I see it though, if there is an "archiver" user with read access to every file to backup, it shouldn't have a login shell nor password, and if there is a need for a HOME, it could be `/var/lib/<my-archiver>` (I think this is quite common, even in some nixos services).

> One last consideration is that if they move in to a new instance, if they want to upload a dump, being able to login as that user would make it easier.

I've never used them myself, but I think Postgresql dumps take care of this. If you restore a database dumped with `pg_dump`, it should restore the proper permissions, so you can do it from the root / posgres user.
