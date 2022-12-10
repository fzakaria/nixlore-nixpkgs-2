From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Sat, 10 Dec 2022 23:15:48 +0000
Message-ID: <192285.rc1045148009@nixpkgs.nixlore.dev>
In-Reply-To: <192285.patch.a6f1bae94614@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.patch.a6f1bae94614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1045148009
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/akkoma.nix b/nixos/tests/akkoma.nix
> @@ -0,0 +1,120 @@
> [...]
> +in
> +{
> +  name = "akkoma";
> +  nodes = {
> +    client = { nodes, pkgs, config, ... }: {
> +      security.pki.certificateFiles = [ "${tlsCert}/cert.pem" ];
> +      networking.extraHosts = hosts nodes;
> +      environment.systemPackages = with pkgs; [ toot sendToot checkFe ];

IIUC instead of adding sendToot here, you can refer to it by its full nixstore path in the test script below. That would have a slight advantage of being clear(er) where sendToot is used.
