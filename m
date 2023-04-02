From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wstunnel: init
Date: Sun, 02 Apr 2023 21:42:49 +0000
Message-ID: <218545.rc1155379381@nixpkgs.nixlore.dev>
In-Reply-To: <218545.patch.2cc3a13bd246@nixpkgs.nixlore.dev>
References: <218545@nixpkgs.nixlore.dev> <218545.patch.2cc3a13bd246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218545#discussion_r1155379381
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -0,0 +1,369 @@
> [...]
> +        description = mdDoc "Local hosts and ports to listen on, plus the remote hosts and ports to forward traffic to. `<local address>:<local port>:<remote address>:<remote port>`";
> +        type = types.listOf types.str;
> +        default = [];
> +        example = [ "127.0.0.1:8080:127.0.0.1:8080" ];
> +      };
> +
> +      dynamicToRemote = mkOption {
> +        description = mdDoc "Host and port for the SOCKS5 proxy to dynamically forward traffic to. Leave this at `null` to disable the SOCKS5 proxy.";

this would also benefit from a submodule type.
