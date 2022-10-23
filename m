From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/endlessh: init module
Date: Sun, 23 Oct 2022 19:07:21 +0000
Message-ID: <197221.rc1002754802@nixpkgs.nixlore.dev>
In-Reply-To: <197221.rc1002753667@nixpkgs.nixlore.dev>
References: <197221@nixpkgs.nixlore.dev> <197221.rc1002753667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197221#discussion_r1002754802
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/endlessh.nix b/nixos/modules/services/security/endlessh.nix
> @@ -0,0 +1,99 @@
> [...]
> +        let
> +          needsPrivileges = cfg.port < 1024;
> +          capabilities = [ "" ] ++ optionals needsPrivileges [ "CAP_NET_BIND_SERVICE" ];
> +          rootDirectory = "/run/endlessh";
> +        in
> +        {
> +          Restart = "always";
> +          ExecStart = with cfg; concatStringsSep " " ([

`ExecStart` **is not shell**. use `utils.escapeSystemdExecArgs` if anything.
