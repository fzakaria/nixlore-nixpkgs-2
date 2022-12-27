From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gonic: init
Date: Tue, 27 Dec 2022 09:13:13 +0000
Message-ID: <207106.rc1057546553@nixpkgs.nixlore.dev>
In-Reply-To: <207106.rc1057345752@nixpkgs.nixlore.dev>
References: <207106@nixpkgs.nixlore.dev> <207106.rc1057345752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207106#discussion_r1057546553
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/gonic.nix b/nixos/modules/services/audio/gonic.nix
> @@ -0,0 +1,81 @@
> [...]
> +        CacheDirectory = "gonic";
> +        WorkingDirectory = "/var/lib/gonic";
> +        RuntimeDirectory = "gonic";
> +        RootDirectory = "/run/gonic";
> +        ReadWritePaths = "";
> +        BindReadOnlyPaths = [
> +          # gonic can access scrobbling services
> +          "${config.environment.etc."ssl/certs/ca-certificates.crt".source}:/etc/ssl/certs/ca-certificates.crt"

I assume the `-` at the beginning shouldn't be there so I left that out.
