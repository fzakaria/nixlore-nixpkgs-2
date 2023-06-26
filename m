From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/static-web-server: create module which uses upstream systemd units
Date: Mon, 26 Jun 2023 23:46:09 +0000
Message-ID: <226977.rc1242946262@nixpkgs.nixlore.dev>
In-Reply-To: <226977.patch.61cb4170fdd0@nixpkgs.nixlore.dev>
References: <226977@nixpkgs.nixlore.dev> <226977.patch.61cb4170fdd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226977#discussion_r1242946262
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/static-web-server/default.nix b/pkgs/servers/static-web-server/default.nix
> @@ -24,6 +24,14 @@ rustPlatform.buildRustPackage rec {
>      "--skip=handle_precondition"
>    ];
>  
> +  # Need to copy in the systemd units for systemd.packages to discover them
> +  postInstall = ''
> +    install -Dm444 -t $out/lib/systemd/system/ systemd/static-web-server.service
> +    install -Dm444 -t $out/lib/systemd/system/ systemd/static-web-server.socket

```suggestion
    install -Dm444 -t $out/lib/systemd/system/ systemd/static-web-server.{service,socket}
```
