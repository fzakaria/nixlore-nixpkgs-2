From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Fri, 19 Mar 2021 14:48:21 +0000
Message-ID: <113994.rc597739422@nixpkgs.nixlore.dev>
In-Reply-To: <113994.rc590746333@nixpkgs.nixlore.dev>
References: <113994@nixpkgs.nixlore.dev> <113994.rc590746333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994#discussion_r597739422
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -347,6 +347,7 @@ in
>        #mailman = 316;  # removed 2019-08-30
>        zigbee2mqtt = 317;
>        # shadow = 318; # unused
> +      calibre-web = 319;

> Aren't hard-coded uids for services supposed to stop being used?

@SuperSandro2000 Ok, will remove. What is the correct way to specify user/group in this case? `calibre-web` needs r/w access to Calibre DB. What should I do in this case? Should I use systemd's `DynamicUser` and add provide some `SupplimentaryGroups` that have r/w access to the DB?
