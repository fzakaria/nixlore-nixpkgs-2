From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TerminusDB
Date: Sat, 12 Nov 2022 21:14:24 +0000
Message-ID: <200913.rc1020807195@nixpkgs.nixlore.dev>
In-Reply-To: <200913.patch.2d778b1b4e2e@nixpkgs.nixlore.dev>
References: <200913@nixpkgs.nixlore.dev> <200913.patch.2d778b1b4e2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200913#discussion_r1020807195
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/terminusdb.nix b/nixos/modules/services/databases/terminusdb.nix
> @@ -0,0 +1,63 @@
> [...]
> +    systemd.services.terminusdb = {
> +      description = "Terminusdb is an open-source, document-graph database";
> +      documentation = [ "https://terminusdb.com/docs" ];
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      environment = {
> +        #https://terminusdb.com/docs/guides/interface-guides/cli#environment
> +        TERMINUSDB_SERVER_NAME = "0.0.0.0";

This should be configurable. The upstream defaults to `127.0.0.1` which is a secure default setting for local use. `::1` would be better because of IPv6.
