From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 19.03.4 -> 20.10.2
Date: Fri, 15 Jan 2021 10:47:01 +0000
Message-ID: <108960.rc558225453@nixpkgs.nixlore.dev>
In-Reply-To: <108960.patch.94c6f1a20034@nixpkgs.nixlore.dev>
References: <108960@nixpkgs.nixlore.dev> <108960.patch.94c6f1a20034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108960#discussion_r558225453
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

Why did you need to change this?
Socket activation is still supported, judging from the [docs](https://docs.docker.com/engine/reference/commandline/dockerd/#daemon-socket-option).
