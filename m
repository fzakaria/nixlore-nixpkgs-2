From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lemmy: improve module and add test
Date: Mon, 01 Aug 2022 22:40:22 +0000
Message-ID: <183613.rc934971820@nixpkgs.nixlore.dev>
In-Reply-To: <183613.patch.a39ae5cfd5dc@nixpkgs.nixlore.dev>
References: <183613@nixpkgs.nixlore.dev> <183613.patch.a39ae5cfd5dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183613#discussion_r934971820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -120,31 +118,31 @@ in
>                path /api/* /pictrs/* feeds/* nodeinfo/*
>              }
>              handle @for_backend {
> -              reverse_proxy 127.0.0.1:${toString cfg.settings.port}
> +              reverse_proxy 0.0.0.0:${toString cfg.settings.port}

This should stay on 127.0.0.1 because we want to connect over localhost. I am not sure if that even would work.
