From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: Add cacerts path to unixd service
Date: Tue, 06 Sep 2022 20:12:19 +0000
Message-ID: <189975.rc964126666@nixpkgs.nixlore.dev>
In-Reply-To: <189975.patch.fb3f7d70b438@nixpkgs.nixlore.dev>
References: <189975@nixpkgs.nixlore.dev> <189975.patch.fb3f7d70b438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189975#discussion_r964126666
X-GitHub-Login: Flakebi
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

Are all of these needed or are they the defaults?
