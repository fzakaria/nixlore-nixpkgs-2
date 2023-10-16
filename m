From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 16 Oct 2023 08:46:10 +0000
Message-ID: <244941.rc1360327926@nixpkgs.nixlore.dev>
In-Reply-To: <244941.rc1359832955@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.rc1359832955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1360327926
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1003,7 +202,7 @@ in
>        type = with types; nullOr path;
>        default = null;
>        example = "/var/lib/hedgedoc/hedgedoc.env";
> -      description = lib.mdDoc ''
> +      description = mdDoc ''
>          Environment file as defined in {manpage}`systemd.exec(5)`.
>  
>          Secrets may be passed to the service without adding them to the world-readable

I guess I got caught by the description mentioning secrets provisioning, which is in general better done using `LoadCredential`. However, after studying the documentation of Hedgedoc on how to configure it, I no longer believe that `LoadCredential` is a good fit here.
