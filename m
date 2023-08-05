From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add GlamorousToolkit package
Date: Sat, 05 Aug 2023 11:27:43 +0000
Message-ID: <240139.rc1285026919@nixpkgs.nixlore.dev>
In-Reply-To: <240139.patch.f64231965061@nixpkgs.nixlore.dev>
References: <240139@nixpkgs.nixlore.dev> <240139.patch.f64231965061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240139#discussion_r1285026919
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glamoroustoolkit/default.nix b/pkgs/development/tools/glamoroustoolkit/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +stdenv.mkDerivation rec {
> +  version = "0.7.2";
> +  name = "GlamorousToolkitVM-${version}";
> +
> +  src = fetchzip {
> +    url = "https://github.com/feenkcom/gtoolkit-vm/releases/download/v0.7.2/GlamorousToolkit-x86_64-unknown-linux-gnu.zip";
> +    sha256 = "Tahe/P0sxmuhSG5JxOkyQGLTOyVrjMEkxvzPc2CBV0Y=";
> +    stripRoot = false;

```suggestion
    url = "https://github.com/feenkcom/gtoolkit-vm/releases/download/v${finalAttrs.version}/GlamorousToolkit-x86_64-unknown-linux-gnu.zip";
    stripRoot = false;
    hash = "sha256-Tahe/P0sxmuhSG5JxOkyQGLTOyVrjMEkxvzPc2CBV0Y=";
```
