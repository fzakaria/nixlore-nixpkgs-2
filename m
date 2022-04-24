From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segyio: init at 1.9.9
Date: Sun, 24 Apr 2022 17:24:01 +0000
Message-ID: <170113.rc857156292@nixpkgs.nixlore.dev>
In-Reply-To: <170113.patch.7346b0410045@nixpkgs.nixlore.dev>
References: <170113@nixpkgs.nixlore.dev> <170113.patch.7346b0410045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170113#discussion_r857156292
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/segyio/default.nix b/pkgs/development/python-modules/segyio/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "equinor";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-L3u5BHS5tARS2aIiQbumADkuzw1Aw4Yuav8H8tRNYNg=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ninja python ];

`python` should not be necessary if you use `buildPythonPackage` instead.
