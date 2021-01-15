From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 19.03.4 -> 20.10.2
Date: Fri, 15 Jan 2021 13:18:20 +0000
Message-ID: <108960.rc558300264@nixpkgs.nixlore.dev>
In-Reply-To: <108960.rc558225453@nixpkgs.nixlore.dev>
References: <108960@nixpkgs.nixlore.dev> <108960.rc558225453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108960#discussion_r558300264
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -155,19 +155,17 @@ in
> [...]
> +          Type = "notify";
>            ExecStart = [
>              ""
>              ''
>                ${cfg.package}/bin/dockerd \
>                  --group=docker \
> -                --host=fd:// \
> +                --host=unix:// \

> complaining

Was it a false warning from dockerd or an actual error, like a docker client that can't connect? If it's a warning, that seems acceptable, because then we can revert https://github.com/NixOS/nixpkgs/pull/109418#event-4209070612 and have a reliable socket activation.
