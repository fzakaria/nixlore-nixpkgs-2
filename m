From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pleroma-otp: init at 2.2.2
Date: Wed, 11 Nov 2020 20:56:26 +0000
Message-ID: <103138.rc521633631@nixpkgs.nixlore.dev>
In-Reply-To: <103138.patch.60b730fd944b@nixpkgs.nixlore.dev>
References: <103138@nixpkgs.nixlore.dev> <103138.patch.60b730fd944b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103138#discussion_r521633631
X-GitHub-Login: flokli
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

Is this using its own bundled version of it, or the nixpkgs-provided version?
I wonder what happened to 768c970c8d339f76947976c31ad2c8723247a8f3, I'd assume requests was patched to use `
/etc/ssl/certs/ca-certificates.crt` instead…
