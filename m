From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onlyoffice-documentserver: added aarch64-linux support
Date: Sat, 26 Aug 2023 22:55:59 +0000
Message-ID: <247769.rc1306574262@nixpkgs.nixlore.dev>
In-Reply-To: <247769.patch.7a570116181f@nixpkgs.nixlore.dev>
References: <247769@nixpkgs.nixlore.dev> <247769.patch.7a570116181f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247769#discussion_r1306574262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/onlyoffice-documentserver/default.nix b/pkgs/servers/onlyoffice-documentserver/default.nix
> @@ -12,27 +12,27 @@
> [...]
> +    version = "7.4.1";
> +    src = let
> +      inherit (lookup.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}")) fileSuffix fileHash;
> +      tag = lib.concatStringsSep "." (lib.take 3 (lib.splitVersion version));
> +      url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${tag}/onlyoffice-documentserver_${fileSuffix}";
> +      hash = "${fileHash}";
> +    in fetchurl {
> +      inherit url hash;

```suggestion
    src = let
      inherit (lookup.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}")) arch hash;
    in fetchurl {
      "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${version}/onlyoffice-documentserver_${arch}.deb";
      inherit hash;
```
no idea why we did this before but it seems no longer necessary, so we can just simplify the code a lot
