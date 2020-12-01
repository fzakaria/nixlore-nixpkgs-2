From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cacert: fix certificate denylist
Date: Tue, 01 Dec 2020 16:21:20 +0000
Message-ID: <105568.rc533543548@nixpkgs.nixlore.dev>
In-Reply-To: <105568.rc533496006@nixpkgs.nixlore.dev>
References: <105568@nixpkgs.nixlore.dev> <105568.rc533496006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105568#discussion_r533543548
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/cacert/default.nix b/pkgs/data/misc/cacert/default.nix
> @@ -66,6 +70,52 @@ stdenv.mkDerivation {
> [...]
> +      blacklistCAToFingerprint = {
> +        # "blacklist" uses the CA name from the NSS bundle, but we check for presence using the SHA256 fingerprint.
> +        "CFCA EV ROOT" = "5C:C3:D7:8E:4E:1D:5E:45:54:7A:04:E6:87:3E:64:F9:0C:F9:53:6D:1C:CC:2E:F8:00:F3:55:C4:C5:FD:70:FD";
> +        "NetLock Arany (Class Gold) Főtanúsítvány" = "6C:61:DA:C3:A2:DE:F0:31:50:6B:E0:36:D2:A6:FE:40:19:94:FB:D1:3D:F9:C8:D4:66:59:92:74:C4:46:EC:98";
> +      };
> +      mapBlacklist = f: concatStringsSep "\n" (mapAttrsToList f blacklistCAToFingerprint);
> +    in runCommand "verify-the-cacert-filter-output" {
> +      inherit openssl;

Done. Tested with `nix-build . -A pkgsCross.raspberryPi.cacert.tests`, produced "/nix/store/z0rxlz0m6zxakkhby24h0hf0jh9v0qfh-verify-the-cacert-filter-output"
