From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.astropy: unbreak
Date: Mon, 28 Dec 2020 01:21:08 +0000
Message-ID: <107770.rc549185923@nixpkgs.nixlore.dev>
In-Reply-To: <107770.patch.7ef5a93fe1a3@nixpkgs.nixlore.dev>
References: <107770@nixpkgs.nixlore.dev> <107770.patch.7ef5a93fe1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107770#discussion_r549185923
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astropy-extension-helpers/default.nix b/pkgs/development/python-modules/astropy-extension-helpers/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  doCheck = false;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "10iqjzmya2h4sk765dlm1pbqypwlqyh8rw59a5m9i63d3klnz2mc";
> +  };
> +  patches = [ ./permissions.patch ];

really pedantic, but follows most other packages:
```suggestion
  version = "0.1";
  format = "pyproject";

  src = fetchPypi {
    inherit pname version;
    sha256 = "10iqjzmya2h4sk765dlm1pbqypwlqyh8rw59a5m9i63d3klnz2mc";
  };
  
  patches = [ ./permissions.patch ];
    
  doCheck = false;
```
