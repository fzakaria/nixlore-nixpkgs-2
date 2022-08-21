From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] srb2, srb2kart: refactor
Date: Sun, 21 Aug 2022 03:14:33 +0000
Message-ID: <187320.rc950779905@nixpkgs.nixlore.dev>
In-Reply-To: <187320.patch.b8542bf7beb3@nixpkgs.nixlore.dev>
References: <187320@nixpkgs.nixlore.dev> <187320.patch.b8542bf7beb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187320#discussion_r950779905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/srb2kart/default.nix b/pkgs/games/srb2kart/default.nix
> @@ -12,25 +12,49 @@
> [...]
> +  # Normal assets found on the official release
> +  assets = stdenv.mkDerivation rec {
> +    pname = "${mainName}-data";
> +    inherit version;
> +    nativeBuildInputs = [ p7zip ];
> +    buildInputs = [ p7zip ];
> +    src = fetchurl {
> +      url = "https://github.com/${owner}/${repo}/releases/download/v${version}/srb2kart-v${fixVersion}-Installer.exe";

```suggestion
      url = "https://github.com/STJr/Kart-Public/releases/download/v${version}/srb2kart-v${lib.replaceStrings ["."] [""] version}-Installer.exe";
```
