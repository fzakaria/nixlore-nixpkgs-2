From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] figma: init at 0.8.1
Date: Sun, 05 Dec 2021 05:12:44 +0000
Message-ID: <136387.rc762511811@nixpkgs.nixlore.dev>
In-Reply-To: <136387.patch.2e3b206f123c@nixpkgs.nixlore.dev>
References: <136387@nixpkgs.nixlore.dev> <136387.patch.2e3b206f123c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136387#discussion_r762511811
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/figma/default.nix b/pkgs/applications/graphics/figma/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +  # Figma executable.
> +  # Currently won't run outside of FHS even with autopatching - needs help.
> +  figma-exec = stdenv.mkDerivation rec {
> +    inherit version;
> +    pname = "figma-exec";
> +    src = pkgs.fetchurl {
> +      url =
> +        "https://github.com/Figma-Linux/figma-linux/releases/download/v${version}/figma-linux_${version}_linux_amd64.zip";

```suggestion
    src = fetchurl {
      url = "https://github.com/Figma-Linux/figma-linux/releases/download/v${version}/figma-linux_${version}_linux_amd64.zip";
```
