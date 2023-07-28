From: "n0emis" <n0emis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxmark3: Replace with rfidresearchgroup fork
Date: Fri, 28 Jul 2023 17:25:30 +0000
Message-ID: <245622.rc1277842753@nixpkgs.nixlore.dev>
In-Reply-To: <245622.patch.dd4a80196d23@nixpkgs.nixlore.dev>
References: <245622@nixpkgs.nixlore.dev> <245622.patch.dd4a80196d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245622#discussion_r1277842753
X-GitHub-Login: n0emis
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

```suggestion
  pname = "proxmark3";
```
