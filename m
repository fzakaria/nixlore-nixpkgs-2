From: "Tasqa" <Tasqa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: Add cacerts path to unixd service
Date: Tue, 06 Sep 2022 14:06:33 +0000
Message-ID: <189975.rc963754850@nixpkgs.nixlore.dev>
In-Reply-To: <189975.rc963740667@nixpkgs.nixlore.dev>
References: <189975@nixpkgs.nixlore.dev> <189975.rc963740667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189975#discussion_r963754850
X-GitHub-Login: Tasqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kanidm.nix b/nixos/tests/kanidm.nix
> @@ -44,11 +44,25 @@ import ./make-test-python.nix ({ pkgs, ... }:
> [...]
> +          uid_attr_map = "spn";
> +          gid_attr_map = "spn";
>          };
>        };
>  
>        networking.hosts."${nodes.server.config.networking.primaryIPAddress}" = [ serverDomain ];
>  
> +      environment.systemPackages = with pkgs; [ ripgrep ];

I'm testing the `kanidm_unixd_status` assertion on the client not on the server, since there was already a client config there.
