From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gonic: init
Date: Sun, 07 May 2023 16:04:41 +0000
Message-ID: <207106.rc1186877640@nixpkgs.nixlore.dev>
In-Reply-To: <207106.rc1186866237@nixpkgs.nixlore.dev>
References: <207106@nixpkgs.nixlore.dev> <207106.rc1186866237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207106#discussion_r1186877640
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/gonic.nix b/nixos/modules/services/audio/gonic.nix
> @@ -0,0 +1,89 @@
> [...]
> +        RuntimeDirectory = "gonic";
> +        RootDirectory = "/run/gonic";
> +        ReadWritePaths = "";
> +        BindReadOnlyPaths = [
> +          # gonic can access scrobbling services
> +          "-/etc/ssl/certs/ca-certificates.crt"
> +          cfg.settings.podcast-path
> +        ] ++ pkgs.gonic.runtimeDeps

has something changed with regards to https://github.com/NixOS/nixpkgs/pull/207106#discussion_r1162965931 ?
