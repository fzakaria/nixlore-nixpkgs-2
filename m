From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prometheus-mail-exporter: support storing `passphrase` outside of the store, use umask when using envsubst
Date: Tue, 19 Jul 2022 16:05:07 +0000
Message-ID: <182104.rc924695833@nixpkgs.nixlore.dev>
In-Reply-To: <182104.patch.92bd77e85e02@nixpkgs.nixlore.dev>
References: <182104@nixpkgs.nixlore.dev> <182104.patch.92bd77e85e02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182104#discussion_r924695833
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mail.nix b/nixos/modules/services/monitoring/prometheus/exporters/mail.nix
> @@ -137,6 +139,13 @@ in
>  {
>    port = 9225;
>    extraOpts = {
> +    environmentFile = mkOption {

(Sorry if this is out-of-place, as I haven't grokked this module yet, but am curious since I recently looked into "keeping secrets out of the Nix store".)

What are your thoughts on having specific options like `passphraseFile` instead of generic `environmentFile`? (Context: I had to play around with envsubst a bit, since I wasn't familiar with it.)
