From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openconnect: Add NixOS module for declarative OpenConnect VPNs
Date: Sun, 27 Mar 2022 14:15:58 +0000
Message-ID: <165883.rc835914153@nixpkgs.nixlore.dev>
In-Reply-To: <165883.rc835910447@nixpkgs.nixlore.dev>
References: <165883@nixpkgs.nixlore.dev> <165883.rc835910447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165883#discussion_r835914153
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

I think we don't need `LoadCredential` here. As far as I understood, `LoadCredential` provides secrets to the process via the filesystem, however here it should be sufficient to just let `StandardInput` read directly from the specified location as we need to use it anyway
