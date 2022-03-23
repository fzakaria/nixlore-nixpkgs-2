From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hostapd: pin config file to known path
Date: Wed, 23 Mar 2022 10:48:26 +0000
Message-ID: <165326.rc833115852@nixpkgs.nixlore.dev>
In-Reply-To: <165326.rc832978664@nixpkgs.nixlore.dev>
References: <165326@nixpkgs.nixlore.dev> <165326.rc832978664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165326#discussion_r833115852
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -211,7 +213,7 @@ in
>          wantedBy = [ "multi-user.target" ];
>  
>          serviceConfig =
> -          { ExecStart = "${pkgs.hostapd}/bin/hostapd ${configFile}";
> +          { ExecStart = "${pkgs.hostapd}/bin/hostapd /etc/hostapd/hostapd.conf";

> not very enthused by making stuff globally accessible

👍

There is an unofficial unwritten "policy" to support what @pennae says.
