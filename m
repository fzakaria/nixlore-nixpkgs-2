From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 1.14.4 -> 1.16.1, python3Packages.python-ipware: init at 0.9.0, python3Packages.tika-client: init at 0.1.0
Date: Wed, 07 Jun 2023 09:39:07 +0000
Message-ID: <232210.rc1221275189@nixpkgs.nixlore.dev>
In-Reply-To: <232210.rc1218728115@nixpkgs.nixlore.dev>
References: <232210@nixpkgs.nixlore.dev> <232210.rc1218728115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232210#discussion_r1221275189
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ipware/default.nix b/pkgs/development/python-modules/python-ipware/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-7oTNFsLPhi+q4ZetX4+ubHXksfQLsTNXlEpdY93Co3M=";
> +  };
> +

Thanks for catching my oversight! I had to switch to using the source from GitHub directly because the unittests are not included in the PyPi tarball.
