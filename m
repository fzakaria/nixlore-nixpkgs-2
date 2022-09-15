From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: Add cacerts path to unixd service
Date: Thu, 15 Sep 2022 14:26:05 +0000
Message-ID: <189975.rc972058070@nixpkgs.nixlore.dev>
In-Reply-To: <189975.rc969584057@nixpkgs.nixlore.dev>
References: <189975@nixpkgs.nixlore.dev> <189975.rc969584057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189975#discussion_r972058070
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

Nevermind, it's not that important to me. I think this is in a good state.
