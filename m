From: "Chickensoupwithrice" <Chickensoupwithrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/freshrss: Wait after network and database
Date: Sat, 13 May 2023 00:47:11 +0000
Message-ID: <231447.rc1192888299@nixpkgs.nixlore.dev>
In-Reply-To: <231447.rc1192530107@nixpkgs.nixlore.dev>
References: <231447@nixpkgs.nixlore.dev> <231447.rc1192530107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231447#discussion_r1192888299
X-GitHub-Login: Chickensoupwithrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
> @@ -243,6 +244,7 @@ in
>          in
>          {
>            description = "Set up the state directory for FreshRSS before use";
> +          after = [ "network.target" ] ++ lib.optional usePostgresql "postgresql.service" ++ lib.optional useMysql "mysql.service";

Thanks for the comments, I'll make the changes :)
