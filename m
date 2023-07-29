From: "nyanotech" <nyanotech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxmark3: Replace with rfidresearchgroup fork
Date: Sat, 29 Jul 2023 01:40:55 +0000
Message-ID: <245622.rc1278208330@nixpkgs.nixlore.dev>
In-Reply-To: <245622.rc1277842753@nixpkgs.nixlore.dev>
References: <245622@nixpkgs.nixlore.dev> <245622.rc1277842753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245622#discussion_r1278208330
X-GitHub-Login: nyanotech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/proxmark3/default.nix b/pkgs/tools/security/proxmark3/default.nix
> @@ -1,61 +1,86 @@
> [...]
> +, withoutFunctions ? []
> +, hardwarePlatform ? if withGeneric then "PM3GENERIC" else "PM3RDV4"
> +, hardwarePlatformExtras ? lib.optionalString withBlueshark "BTADDON"
> +, standalone ? "LF_SAMYRUN"
> +}:
> +assert withBlueshark -> stdenv.hostPlatform.isLinux;
> +stdenv.mkDerivation rec {
> +  pname = "proxmark3-rrg";

\>_<

fixed
