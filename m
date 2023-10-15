From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Sun, 15 Oct 2023 08:32:41 +0000
Message-ID: <244941.rc1359832955@nixpkgs.nixlore.dev>
In-Reply-To: <244941.patch.abe468822f04@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.patch.abe468822f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1359832955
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

Might as well also migrate from `EnvironmentFile` to `LoadCredential`
https://www.freedesktop.org/software/systemd/man/systemd.exec.html#Credentials
https://systemd.io/CREDENTIALS/
