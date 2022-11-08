From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Tue, 08 Nov 2022 22:55:18 +0000
Message-ID: <198470.rc1017200873@nixpkgs.nixlore.dev>
In-Reply-To: <198470.rc1017197867@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev> <198470.rc1017197867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#discussion_r1017200873
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -88,32 +88,32 @@ in {
>  
>      enableBrokenCiphersForSSE = mkOption {
>        type = types.bool;
> -      # Workaround can be removed at backport-time for 22.11.
> -      default = !(versionOlder stateVersion "22.11");
> +      default = versionOlder stateVersion "22.11";

I read the opposite: `if stateVersion < 22.11 then true else false`

Older version means smaller version number, right ?
