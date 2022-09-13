From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: Add cacerts path to unixd service
Date: Tue, 13 Sep 2022 12:50:39 +0000
Message-ID: <189975.rc969584057@nixpkgs.nixlore.dev>
In-Reply-To: <189975.patch.fb3f7d70b438@nixpkgs.nixlore.dev>
References: <189975@nixpkgs.nixlore.dev> <189975.patch.fb3f7d70b438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189975#discussion_r969584057
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kanidm.nix b/nixos/tests/kanidm.nix
> @@ -44,6 +44,12 @@ import ./make-test-python.nix ({ pkgs, ... }:
> [...]
>          clientSettings = {
>            uri = "https://${serverDomain}";
> +          verify_ca = true;
> +          verify_hostnames = true;
> +        };
> +        enablePam = true;
> +        unixSettings = {
> +          pam_allowed_login_groups = [ "shell" ];

Sorry to not have asked about this earlier, but why is this necessary? If I remove the line the test still succeeds.

Does the `shell` group have any special meaning on Unix?
