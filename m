From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.blobfile: init at 2.0.1
Date: Tue, 07 Mar 2023 20:25:04 +0000
Message-ID: <219647.rc1128544070@nixpkgs.nixlore.dev>
In-Reply-To: <219647.patch.7e4ddf69e2f7@nixpkgs.nixlore.dev>
References: <219647@nixpkgs.nixlore.dev> <219647.patch.7e4ddf69e2f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219647#discussion_r1128544070
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blobfile/default.nix b/pkgs/development/python-modules/blobfile/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version format;
> +    python = "py3";
> +    dist = "py3";
> +
> +    hash = "sha256-b1Gz6UjzCpLnNKl0sk/ND2pRhB/Qg96WiJkjFIE1jaI=";
> +  };

```suggestion
  format = "setuptools";

  src = fetchFromGitHub {
    owner = "christopher-hesse";
    repo = "blobfile";
    rev = "v${version}";
    hash = "sha256-EUU/ZORqri3EIUUAho6cNdRgH+we13AgHyTjsY6tCWg=";
  };
```

It's a bit silly that they don't provide a source dist on pypi (only wheel), but building from GitHub is probably preferred to building from a wheel

(I don't feel that strongly about it, though, and an actual Python maintainer might have better input there)
