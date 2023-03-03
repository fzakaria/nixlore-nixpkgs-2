From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monocraft: 1.4 -> 2.4
Date: Fri, 03 Mar 2023 21:14:03 +0000
Message-ID: <216874.rc1125015877@nixpkgs.nixlore.dev>
In-Reply-To: <216874.patch.fa8ecdced888@nixpkgs.nixlore.dev>
References: <216874@nixpkgs.nixlore.dev> <216874.patch.fa8ecdced888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216874#discussion_r1125015877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/monocraft/default.nix b/pkgs/data/fonts/monocraft/default.nix
> @@ -1,28 +1,40 @@
> [...]
>  
> -stdenv.mkDerivation rec {
> +let
> +  version = "2.4";
> +  repository = "https://github.com/IdreesInc/Monocraft";
> +  relArtifact = name: hash: fetchurl {
> +    inherit name hash;
> +    url = "${repository}/releases/download/v${version}/${name}";

```suggestion
  relArtifact = name: hash: fetchurl {
    inherit name hash;
    url = "$https://github.com/IdreesInc/Monocraft/releases/download/v${version}/${name}";
```
