From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hydrus-api: 4.0.0 -> 5.0.0
Date: Tue, 27 Jun 2023 06:37:43 +0000
Message-ID: <218835.rc1243210250@nixpkgs.nixlore.dev>
In-Reply-To: <218835.patch.a06fd8262896@nixpkgs.nixlore.dev>
References: <218835@nixpkgs.nixlore.dev> <218835.patch.a06fd8262896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218835#discussion_r1243210250
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hydrus-api/poetry-core.patch b/pkgs/development/python-modules/hydrus-api/poetry-core.patch
> @@ -0,0 +1,10 @@
> [...]
> +--- a/pyproject.toml
> ++++ b/pyproject.toml
> +@@ -33,4 +33,4 @@ line_length = 120
> + 
> + [build-system]
> + requires = ["poetry>=0.12"]
> +-build-backend = "poetry.masonry.api"
> ++build-backend = "poetry.core.masonry.api"

I'd prefer using `substituteInPlace` inside `postPatch` to modify `pyproject.toml`, since the patch file is sensitive to change in line numbers.
