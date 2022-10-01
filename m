From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin4: 6.13 -> 6.14
Date: Sat, 01 Oct 2022 19:33:31 +0000
Message-ID: <192615.rc985136469@nixpkgs.nixlore.dev>
In-Reply-To: <192615.rc980917123@nixpkgs.nixlore.dev>
References: <192615@nixpkgs.nixlore.dev> <192615.rc980917123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192615#discussion_r985136469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -84,6 +84,18 @@ let
> [...]
> +      version = "4.1.5";
> +      src = oldAttrs.src.override {
> +        inherit version;
> +        sha256 = "sha256-98jKcHDv/+mls7QVWeGvGcmoYOGCspxM7w5/2RjJxoM=";
> +      };
> +      propagatedBuildInputs = oldAttrs.propagatedBuildInputs ++ [
> +        pythonPackages.flask_mail
> +        pythonPackages.pyqrcode

```suggestion
      propagatedBuildInputs = oldAttrs.propagatedBuildInputs ++ [
        final.flask_mail
        final.pyqrcode
```
I mean like this. Otherwise we might get infinite recursion from using the variable we assign to later.
