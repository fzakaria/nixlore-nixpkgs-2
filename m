From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/devpi-server: init
Date: Tue, 06 Jun 2023 08:06:38 +0000
Message-ID: <230696.rc1219138807@nixpkgs.nixlore.dev>
In-Reply-To: <230696.patch.0c26ebe5e204@nixpkgs.nixlore.dev>
References: <230696@nixpkgs.nixlore.dev> <230696.patch.0c26ebe5e204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230696#discussion_r1219138807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/devpi-server.nix b/nixos/modules/services/web-servers/devpi-server.nix
> @@ -0,0 +1,78 @@
> [...]
> +          (if cfg.replica
> +          then [
> +             "--role=replica"
> +             "--master-url=${cfg.primaryUrl}"
> +           ]
> +           else [ "--role=master" ]);
> +        in
> +          "${pkgs.devpi-server}/bin/devpi-server ${concatStringsSep " " args}";

```suggestion
        ExecStart = let
          args = [
            "--request-timeout=5"
            "--serverdir=${serverDir}"
            "--secretfile=\${CREDENTIALS_DIRECTORY}/devpi-secret-file"
          ] ++ if cfg.replica then [
            "--role=replica"
            "--master-url=${cfg.primaryUrl}"
          ] else [
            "--role=master"
          ];
        in
          "${pkgs.devpi-server}/bin/devpi-server ${concatStringsSep " " args}";
```
