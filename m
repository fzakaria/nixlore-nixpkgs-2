From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openconnect: Add NixOS module for declarative OpenConnect VPNs
Date: Sun, 27 Mar 2022 14:17:54 +0000
Message-ID: <165883.rc835914411@nixpkgs.nixlore.dev>
In-Reply-To: <165883.rc835910447@nixpkgs.nixlore.dev>
References: <165883@nixpkgs.nixlore.dev> <165883.rc835910447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165883#discussion_r835914411
X-GitHub-Login: pennae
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

we don't need it, but it would've been nice to use if it's easily possible. that way hardening the service later on (which we haven't looked at yet) might become easier. but for now it is totally fine without :)
