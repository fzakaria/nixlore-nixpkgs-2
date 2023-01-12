From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ath9k-htc-blobless-firmware: init at 1.4.0
Date: Thu, 12 Jan 2023 19:36:52 +0000
Message-ID: <208685.rc1068558638@nixpkgs.nixlore.dev>
In-Reply-To: <208685.rc1068279076@nixpkgs.nixlore.dev>
References: <208685@nixpkgs.nixlore.dev> <208685.rc1068279076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208685#discussion_r1068558638
X-GitHub-Login: ghost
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

So it can be called both by `<nixpkgs/lib/update.nix>` (which expects the attribute to be a shell script) and by `nix build` (which expects the attribute to be a derivation).
