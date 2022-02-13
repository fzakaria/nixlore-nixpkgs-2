From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.databases: 0.5.4 -> 0.5.5, python3Packages.ormar: 0.10.23 -> 0.10.24
Date: Sun, 13 Feb 2022 18:34:47 +0000
Message-ID: <159841.rc805397907@nixpkgs.nixlore.dev>
In-Reply-To: <159841.patch.66da079bd12e@nixpkgs.nixlore.dev>
References: <159841@nixpkgs.nixlore.dev> <159841.patch.66da079bd12e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159841#discussion_r805397907
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ormar/default.nix b/pkgs/development/python-modules/ormar/default.nix
> @@ -1,79 +1,90 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace 'SQLAlchemy = ">=1.3.18,<=1.4.29"' 'SQLAlchemy = ">=1.3.18"' \
> +      --replace 'databases = ">=0.3.2,!=0.5.0,!=0.5.1,!=0.5.2,!=0.5.3,<0.5.5"' 'databases = ">=0.5.5"'
> +  '';
> +
> +  disabledTests = [
> +    "test_bulk_operations_with_json"

Please add a reason why it is disabled.
