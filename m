From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] naev: 0.5.0 -> 0.10.4
Date: Fri, 03 Mar 2023 17:28:51 +0000
Message-ID: <217863.rc1124791910@nixpkgs.nixlore.dev>
In-Reply-To: <217863.patch.bb45fbc2cdf5@nixpkgs.nixlore.dev>
References: <217863@nixpkgs.nixlore.dev> <217863.patch.bb45fbc2cdf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217863#discussion_r1124791910
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/naev/default.nix b/pkgs/games/naev/default.nix
> @@ -1,42 +1,87 @@
> [...]
> -  version = "0.5.0";
> -  name = "${pname}-${version}";
> +  version = "v0.10.4";
>  in
> -stdenv.mkDerivation {
> -  inherit name;
> +stdenv.mkDerivation rec {
> +  inherit pname version;

```suggestion
stdenv.mkDerivation rec {
  pname = "naev";
  version = "0.10.4";
```
if we are using rec anyway, this let in is rather pointless
