From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin4: 6.13 -> 6.14
Date: Tue, 27 Sep 2022 08:30:26 +0000
Message-ID: <192615.rc980930014@nixpkgs.nixlore.dev>
In-Reply-To: <192615.rc980917123@nixpkgs.nixlore.dev>
References: <192615@nixpkgs.nixlore.dev> <192615.rc980917123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192615#discussion_r980930014
X-GitHub-Login: gador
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

I'm unclear why we shouldn't use `oldAttrs` here. A little bit above I used `prev` in `flask-security-too = prev.flask-security-too.overridePythonAttrs (oldAttrs: rec {` 
Could you elaborate?
