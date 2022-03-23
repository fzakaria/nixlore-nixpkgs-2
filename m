From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hostapd: pin config file to known path
Date: Wed, 23 Mar 2022 08:22:53 +0000
Message-ID: <165326.rc832978664@nixpkgs.nixlore.dev>
In-Reply-To: <165326.patch.86d0638e11c9@nixpkgs.nixlore.dev>
References: <165326@nixpkgs.nixlore.dev> <165326.patch.86d0638e11c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165326#discussion_r832978664
X-GitHub-Login: pennae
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

this also requires a `restartTriggers` entry for `configFile`, otherwise hostpad will not be restarted when the config file changes.

not very enthused by making stuff globally accessible though to be honest. would be much nicer if there was some kind of (interactive?) nix-diff that takes two derivations and a path, then diffs the closures of that path in both inputs.
