From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/freshrss: Wait after network and database
Date: Thu, 08 Jun 2023 10:15:49 +0000
Message-ID: <231447.rc1222804834@nixpkgs.nixlore.dev>
In-Reply-To: <231447.patch.cb0cb50d4bdc@nixpkgs.nixlore.dev>
References: <231447@nixpkgs.nixlore.dev> <231447.patch.cb0cb50d4bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231447#discussion_r1222804834
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
> @@ -273,6 +277,8 @@ in
>  
>        systemd.services.freshrss-updater = {
>          description = "FreshRSS feed updater";
> +        wants = [ "network-online.target" ];
> +        bindsTo = optional usePostgresql "postgresql.service" ++ optional useMysql "mysql.service";
>          after = [ "freshrss-config.service" ];
>          wantedBy = [ "multi-user.target" ];

```suggestion
        # immediate run freshrss-updater after freshrss-config.service runs
        wantedBy = [ "freshrss-config.service" ];
        # make sure freshrss-config.service is active when freshrss-updater is started by a timer
        requires = [ "freshrss-config.service" ];
        after = [ "freshrss-config.service" ];
```
