From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Budgie Desktop
Date: Wed, 29 Mar 2023 03:55:33 +0000
Message-ID: <216737.rc1151366262@nixpkgs.nixlore.dev>
In-Reply-To: <216737.rc1109247859@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev> <216737.rc1109247859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737#discussion_r1151366262
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/budgie/budgie-control-center/paths.patch b/pkgs/desktops/budgie/budgie-control-center/paths.patch
> @@ -0,0 +1,198 @@
> [...]
> +--- a/panels/user-accounts/user-utils.c
> ++++ b/panels/user-accounts/user-utils.c
> +@@ -497,7 +497,7 @@ is_valid_username_async (const gchar *username,
> +          * future, so it would be nice to have some official way for this
> +          * instead of relying on the current "--login" implementation.
> +          */
> +-        argv[0] = "/usr/sbin/usermod";
> ++        argv[0] = "@shadow@/bin/usermod";

> Is adding users in *-control-center actually works with e.g. users.mutableUsers enabled

I was able to create a new user and log in with its account.

Screenshots
![Captura desde 2023-03-29 00-51-47](https://user-images.githubusercontent.com/62166915/228422379-2ded9ce1-08c0-4568-b4fb-5255cda2be81.png)
![imagen](https://user-images.githubusercontent.com/62166915/228422686-5a3b5f44-bf0e-49a3-8bb7-8dce9a660407.png)
