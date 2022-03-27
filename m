From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openconnect: Add NixOS module for declarative OpenConnect VPNs
Date: Sun, 27 Mar 2022 14:19:50 +0000
Message-ID: <165883.rc835914709@nixpkgs.nixlore.dev>
In-Reply-To: <165883.rc835910447@nixpkgs.nixlore.dev>
References: <165883@nixpkgs.nixlore.dev> <165883.rc835910447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165883#discussion_r835914709
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openconnect.nix b/nixos/modules/services/networking/openconnect.nix
> @@ -0,0 +1,154 @@
> [...]
> +      after = [ "network.target" "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = if needsPasswordFile
> +          then "${pkgs.bash}/bin/sh -c 'cat ${passwordFile} | ${openconnect}/bin/openconnect --config=${generateConfig name icfg} ${icfg.gateway}'"
> +          else "${openconnect}/bin/openconnect --config='${generateConfig name icfg} ${icfg.gateway}'";

That's definitely a good idea - this module should also be fairly easy to harden because it is stateless and just needs network access
