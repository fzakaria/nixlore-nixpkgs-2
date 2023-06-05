From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/freshrss: Wait after network and database
Date: Mon, 05 Jun 2023 16:44:52 +0000
Message-ID: <231447.rc1218331708@nixpkgs.nixlore.dev>
In-Reply-To: <231447.patch.cb0cb50d4bdc@nixpkgs.nixlore.dev>
References: <231447@nixpkgs.nixlore.dev> <231447.patch.cb0cb50d4bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231447#discussion_r1218331708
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
> +        bindsTo = [ ] ++ optional usePostgresql "postgresql.service" ++ optional useMysql "mysql.service";

```suggestion
        bindsTo = optional usePostgresql "postgresql.service" ++ optional useMysql "mysql.service";
```
