From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Tue, 21 Nov 2023 22:42:53 +0000
Message-ID: <218020.rc1401300225@nixpkgs.nixlore.dev>
In-Reply-To: <218020.rc1396259806@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.rc1396259806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r1401300225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -478,6 +505,53 @@ in
> [...]
> +
> +          extraConfig = ''
> +            default_type "image";
> +          '' + nginxCommonHeaders;
> +        };
> +
> +        locations."^~ /repo-avatars/" = lib.mkIf (cfg.settings.picture.REPOSITORY_AVATAR_STORAGE_TYPE == "local") {
> +          alias = "${cfg.stateDir}/${cfg.settings.picture.REPOSITORY_AVATAR_UPLOAD_PATH}/";

the problem is that the files are chowned gitea:gitea. I restarted nginx 

```
 ➜ sudo ls -lah /var/lib/gitea/data/avatars
total 169K
drwxr-x---  3 gitea gitea   33 Oct 31 03:54 .
drwxr-x--- 16 gitea gitea   17 Nov 20 15:31 ..
-rw-r-----  1 gitea gitea 1.9K May 20  2022 00e4e60d7ef9452422d8a1a526f43778
-rw-r-----  1 gitea gitea 1.4K May 20  2022 11
-rw-r-----  1 gitea gitea 1.7K May 20  2022 12
-rw-r-----  1 gitea gitea  571 May 20  2022 13
-rw-r-----  1 gitea gitea 1.2K May 20  2022 14
-rw-r-----  1 gitea gitea  583 May 20  2022 17
```

I just noticed that the paths are not fully correct.
