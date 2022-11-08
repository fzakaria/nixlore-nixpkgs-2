From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Tue, 08 Nov 2022 22:50:26 +0000
Message-ID: <198470.rc1017197867@nixpkgs.nixlore.dev>
In-Reply-To: <198470.patch.35b146ca31ea@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev> <198470.patch.35b146ca31ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#discussion_r1017197867
X-GitHub-Login: RaitoBezarius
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

Hm, shouldn't that be a not here?
I read it as: `if stateVersion > 22.11 then true else false`, meaning, broken ciphers for SSE are enabled for ≥ 23.05 and disabled for ≤ 22.11, which is the contrary of what we want. Did I miss something about the logic of that function?
