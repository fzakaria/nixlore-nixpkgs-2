From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ath9k-htc-blobless-firmware: init at 1.4.0
Date: Fri, 13 Jan 2023 12:56:24 +0000
Message-ID: <208685.rc1069409978@nixpkgs.nixlore.dev>
In-Reply-To: <208685.rc1068279076@nixpkgs.nixlore.dev>
References: <208685@nixpkgs.nixlore.dev> <208685.rc1068279076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208685#discussion_r1069409978
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/ath9k/default.nix b/pkgs/os-specific/linux/firmware/ath9k/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +
> +  passthru = {
> +    inherit (finalAttrs) src;
> +    updateScript = writeScript "${finalAttrs.pname}-${finalAttrs.version}-updateScript" ''
> +      nix-shell '<nixpkgs>' -A ${finalAttrs.pname}${lib.optionalString enableUnstable "-unstable"}.passthru.update \
> +      > pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-${finalAttrs.version}.nix
> +    '';
> +    update = stdenv.mkDerivation {

We don't need both. You either call one or the other.
