From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Mon, 01 Jan 2024 20:21:27 +0000
Message-ID: <257733.rc1439080351@nixpkgs.nixlore.dev>
In-Reply-To: <257733.patch.bb52194e8eba@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.patch.bb52194e8eba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1439080351
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tachidesk-server/package.nix b/pkgs/by-name/ta/tachidesk-server/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "tachidesk-server";
> +  version = "0.7.0";
> +  revision = 1197;
> +
> +  src = fetchurl {
> +    url = "https://github.com/Suwayomi/Tachidesk-Server/releases/download/v0.7.0/Tachidesk-Server-v${finalAttrs.version}-r${toString finalAttrs.revision}.jar";

```suggestion
    url = "https://github.com/Suwayomi/Tachidesk-Server/releases/download/v${finalAttrs.version}/Tachidesk-Server-v${finalAttrs.version}-r${toString finalAttrs.revision}.jar";
```
