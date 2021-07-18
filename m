From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requests-futures: init at 1.0.0
Date: Sun, 18 Jul 2021 10:22:05 +0000
Message-ID: <130535.rc671819339@nixpkgs.nixlore.dev>
In-Reply-To: <130535.patch.4c156c005497@nixpkgs.nixlore.dev>
References: <130535@nixpkgs.nixlore.dev> <130535.patch.4c156c005497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130535#discussion_r671819339
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-futures/default.nix b/pkgs/development/python-modules/requests-futures/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "35547502bf1958044716a03a2f47092a89efe8f9789ab0c4c528d9c9c30bc148";
> +  };
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  doCheck = false;

Add reason why tests are disabled. We can at least try that the module imports correctly:

```suggestion
  # tests are disabled because they require being online
  doCheck = false;

  pythonImportsCheck = [ "requests_futures" ];
```
