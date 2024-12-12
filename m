From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] changedetection-io: 0.39.20.4 -> 0.39.21.1
Date: Thu, 12 Dec 2024 09:25:00 +0000
Message-ID: <200114.rc1881695818@nixpkgs.nixlore.dev>
In-Reply-To: <200114.rc1802140386@nixpkgs.nixlore.dev>
References: <200114@nixpkgs.nixlore.dev> <200114.rc1802140386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200114#discussion_r1881695818
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/changedetection-io.nix b/nixos/modules/services/web-apps/changedetection-io.nix
> @@ -138,7 +138,8 @@ in
>            StateDirectory = mkIf defaultStateDir "changedetection-io";
>            StateDirectoryMode = mkIf defaultStateDir "0750";
>            WorkingDirectory = cfg.datastorePath;
> -          Environment = lib.optional (cfg.baseURL != null) "BASE_URL=${cfg.baseURL}"
> +          Environment = [ "HIDE_REFERER=true" ]

Can confirm, however I figured out that just adding `HIDE_REFERER=false` to `systemd.services.changedetection-io.serviceConfig.Environment` also fixes it if you don't want to use the environment file
