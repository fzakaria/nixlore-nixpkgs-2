From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/freshrss: Wait after network and database
Date: Thu, 08 Jun 2023 10:48:43 +0000
Message-ID: <231447.rc1222861588@nixpkgs.nixlore.dev>
In-Reply-To: <231447.patch.cb0cb50d4bdc@nixpkgs.nixlore.dev>
References: <231447@nixpkgs.nixlore.dev> <231447.patch.cb0cb50d4bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231447#discussion_r1222861588
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
> @@ -243,6 +244,9 @@ in
>          in
>          {
>            description = "Set up the state directory for FreshRSS before use";
> +          wants = [ "network-online.target" ];
> +          after = [ "network-online.target" ];
> +          bindsTo = [ ] ++ optional usePostgresql "postgresql.service" ++ optional useMysql "mysql.service";

```suggestion
          requires = optional usePostgresql "postgresql.service" ++ optional useMysql "mysql.service";
```

After checking the postgresql service, I find that `requires` seems to be enough here.

`[ ]` is not needed.
