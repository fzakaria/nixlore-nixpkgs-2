From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expidus.file-manager: init at 0.1.2
Date: Wed, 14 Jun 2023 13:08:06 +0000
Message-ID: <237660.rc1229593083@nixpkgs.nixlore.dev>
In-Reply-To: <237660.patch.27c3ccab53c3@nixpkgs.nixlore.dev>
References: <237660@nixpkgs.nixlore.dev> <237660.patch.27c3ccab53c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237660#discussion_r1229593083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/expidus/default.nix b/pkgs/desktops/expidus/default.nix
> @@ -0,0 +1,5 @@
> +{ lib, callPackage }:
> +with lib;
> +genAttrs [
> +  "file-manager"
> +] (name: callPackage (./. + "/${name}") {})

```suggestion
{ callPackage }:

{
 file-manager = callPackage ./file-manager { };
}
```
otherwise we cannot overwrite inputs of specific packages
