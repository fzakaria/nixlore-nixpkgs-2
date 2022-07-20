From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prometheus-mail-exporter: support storing `passphrase` outside of the store, use umask when using envsubst
Date: Wed, 20 Jul 2022 18:36:44 +0000
Message-ID: <182104.rc925942429@nixpkgs.nixlore.dev>
In-Reply-To: <182104.rc924695833@nixpkgs.nixlore.dev>
References: <182104@nixpkgs.nixlore.dev> <182104.rc924695833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182104#discussion_r925942429
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mail.nix b/nixos/modules/services/monitoring/prometheus/exporters/mail.nix
> @@ -137,6 +139,13 @@ in
>  {
>    port = 9225;
>    extraOpts = {
> +    environmentFile = mkOption {

First of all, it's for simplicity because otherwise you'd have to mess around with rendering the options into a JSON file even more. Second, you can define multiple servers with passphrases and you'd have to dynamically generate replacement strings for several passphrases which is also kinda messy.

So basically, if you have a single secret, `*File` + `replace-secret` is fine, otherwise I prefer `envsubst` (if the config format from a package doesn't support env vars already).
