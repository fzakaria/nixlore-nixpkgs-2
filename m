From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Sat, 30 Jan 2021 19:21:28 +0000
Message-ID: <109393.rc567301387@nixpkgs.nixlore.dev>
In-Reply-To: <109393.patch.c61c0cc04f46@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.patch.c61c0cc04f46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r567301387
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee-clef.nix b/nixos/modules/services/networking/bee-clef.nix
> @@ -93,13 +96,16 @@ in {
>          home = cfg.dataDir;
>          createHome = false;
>          isSystemUser = true;
> -        description = "bee-clef user";
> -        uid = config.ids.uids.bee-clef;
> +        description = "user for the bee-clef service";
> +        # TODO why does this fail for me? i see the exact same thing in other services
> +        #uid = config.ids.uids.bee-clef;

@SuperSandro2000 any comment on this?

do i need this? if yes, why doesn't it work?

i assume it's some kind of database to make uid and gid sticky if the users are coming and going according to the config changes?
