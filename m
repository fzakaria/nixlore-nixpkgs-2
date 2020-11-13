From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pleroma-otp: init at 2.2.2
Date: Fri, 13 Nov 2020 19:20:09 +0000
Message-ID: <103138.rc523173288@nixpkgs.nixlore.dev>
In-Reply-To: <103138.rc521633631@nixpkgs.nixlore.dev>
References: <103138@nixpkgs.nixlore.dev> <103138.rc521633631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103138#discussion_r523173288
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pleroma.nix b/nixos/tests/pleroma.nix
> @@ -0,0 +1,265 @@
> [...]
> +import ./make-test-python.nix ({ pkgs, ... }:
> +  let
> +  send-toot = pkgs.writeScriptBin "send-toot" ''
> +    set -eux
> +    # toot is using the requests library internally. This library
> +    # sadly embed its own certificate store instead of relying on the
> +    # system one. Overriding this pretty bad default behaviour.
> +    export REQUESTS_CA_BUNDLE=/etc/ssl/certs/ca-certificates.crt

Mystery solved: the patch is no more.

https://github.com/NixOS/nixpkgs/blob/54985aeaf714505611f83589e57236010baee408/pkgs/development/python-modules/requests/default.nix#L13

On one hand I'd be up to open an issue for that, on the other hand, this is really NixOS-specific, not sure we should patch it directly in nixpkgs. :thinking:
