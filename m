From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emscripten: 3.0.0 -> 3.1.12
Date: Sat, 04 Jun 2022 18:12:52 +0000
Message-ID: <175358.rc889601098@nixpkgs.nixlore.dev>
In-Reply-To: <175358.rc885071956@nixpkgs.nixlore.dev>
References: <175358@nixpkgs.nixlore.dev> <175358.rc885071956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175358#discussion_r889601098
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filecheck/default.nix b/pkgs/development/python-modules/filecheck/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  pname = "filecheck";
> +  version = "0.0.22";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-Ae4ye2t0LO0v2eRDGdLXBqRXPl4O5yYZONDeFqd+XAY=";
> +  };
> +

Changing to github source is a standard procedure to get tests executed which we should always do if they work in the sandbox.

Building from poetry is easy. Add ``format = "pyproject";`` and check if the project uses poetry or poetry-core and add that to nativeBuildInputs.
