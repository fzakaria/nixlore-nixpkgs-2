From: "Tasqa" <Tasqa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: Add cacerts path to unixd service
Date: Wed, 07 Sep 2022 10:37:55 +0000
Message-ID: <189975.rc964676348@nixpkgs.nixlore.dev>
In-Reply-To: <189975.rc964126666@nixpkgs.nixlore.dev>
References: <189975@nixpkgs.nixlore.dev> <189975.rc964126666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189975#discussion_r964676348
X-GitHub-Login: Tasqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kanidm.nix b/nixos/tests/kanidm.nix
> @@ -44,11 +44,25 @@ import ./make-test-python.nix ({ pkgs, ... }:
> [...]
> +        unixSettings = {
> +          pam_allowed_login_groups = [ "shell" ];
> +          default_shell = "/run/current-system/sw/bin/bash";
> +          home_prefix = "/home/";
> +          home_attr = "uuid";
> +          home_alias = "spn";
> +          uid_attr_map = "spn";
> +          gid_attr_map = "spn";

I checked again and only `pam_allowed_login_groups` is required.
