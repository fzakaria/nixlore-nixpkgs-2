From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.aioinflux: init at 0.9.0
Date: Thu, 04 Feb 2021 10:29:34 +0000
Message-ID: <111849.rc570113205@nixpkgs.nixlore.dev>
In-Reply-To: <111849.patch.b65b13fa8ce7@nixpkgs.nixlore.dev>
References: <111849@nixpkgs.nixlore.dev> <111849.patch.b65b13fa8ce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111849#discussion_r570113205
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioinflux/default.nix b/pkgs/development/python-modules/aioinflux/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  version = "0.9.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1jy5mcg9wdz546s9wdwsgkxhm2ac4dmphd9vz243db39j1m0a3bj";
> +  };
> +
> +  propagatedBuildInputs = [ aiohttp ciso8601 pandas ];

`pandas` is one of the [`extras_require`](https://github.com/gusutabopb/aioinflux/blob/master/setup.py#L43-L53). 

One opinion is to not add `extras_require` (#62833).
