From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 19.03.4 -> 20.10.2
Date: Fri, 15 Jan 2021 13:37:31 +0000
Message-ID: <108960.rc558310874@nixpkgs.nixlore.dev>
In-Reply-To: <108960.rc558225453@nixpkgs.nixlore.dev>
References: <108960@nixpkgs.nixlore.dev> <108960.rc558225453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108960#discussion_r558310874
X-GitHub-Login: mikroskeem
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

No, that was an error from `dockerd`, causing daemon not to start.
