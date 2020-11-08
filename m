From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pleroma-otp: init at 2.2.2
Date: Sun, 08 Nov 2020 21:29:34 +0000
Message-ID: <103138.rc519479459@nixpkgs.nixlore.dev>
In-Reply-To: <103138.patch.60b730fd944b@nixpkgs.nixlore.dev>
References: <103138@nixpkgs.nixlore.dev> <103138.patch.60b730fd944b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103138#discussion_r519479459
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pleroma.nix b/nixos/tests/pleroma.nix
> @@ -0,0 +1,270 @@
> [...]
> +    ${nodes.client.config.networking.primaryIPAddress} client.nixos.test
> +  '';
> +in import ./make-test-python.nix {
> +  name = "pleroma";
> +  nodes = {
> +    client = { nodes, pkgs, config, ... }: {
> +      security.pki.certificateFiles = [ "${tls-cert pkgs}/cert.pem" ];
> +      console.keyMap = "fr-bepo";

Huh, that is uncommon and unexpected :)
