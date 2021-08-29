From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ytmdl: 2021.06.26 -> 2021.08.01
Date: Sun, 29 Aug 2021 20:14:22 +0000
Message-ID: <136082.rc698065101@nixpkgs.nixlore.dev>
In-Reply-To: <136082.patch.87e41eca9c24@nixpkgs.nixlore.dev>
References: <136082@nixpkgs.nixlore.dev> <136082.patch.87e41eca9c24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136082#discussion_r698065101
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/youtube-search-python/default.nix b/pkgs/development/python-modules/youtube-search-python/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildPythonPackage, isPy27, fetchPypi, httpx }:
> +
> +buildPythonPackage rec {
> +  pname = "youtube-search-python";
> +  version = "1.4.7";
> +
> +  disabled = isPy27;

```suggestion
  disabled = pythonOlder "3.6";;
```

see https://github.com/alexmercerind/youtube-search-python/blob/main/setup.py#L27. Just to be on the safe site.
