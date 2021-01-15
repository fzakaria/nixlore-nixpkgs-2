From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 19.03.4 -> 20.10.2
Date: Fri, 15 Jan 2021 12:39:38 +0000
Message-ID: <108960.rc558280245@nixpkgs.nixlore.dev>
In-Reply-To: <108960.rc558225453@nixpkgs.nixlore.dev>
References: <108960@nixpkgs.nixlore.dev> <108960.rc558225453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108960#discussion_r558280245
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

A leftover which shouldn't ever got here.

Though I had a very odd issue when I used `fd://` - Docker kept complaining about being unable to find sockets and if I'm even launching it with systemd. Now the issue appears to be vanished 🤔
