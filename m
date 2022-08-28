From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.jupyterlab_server: fix failing build, python310Packages.jupyterlab_server: 2.15.0 -> 2.15.1
Date: Sun, 28 Aug 2022 19:04:16 +0000
Message-ID: <188608.rc956768959@nixpkgs.nixlore.dev>
In-Reply-To: <188608.patch.160cc4106872@nixpkgs.nixlore.dev>
References: <188608@nixpkgs.nixlore.dev> <188608.patch.160cc4106872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188608#discussion_r956768959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterlab_server/default.nix b/pkgs/development/python-modules/jupyterlab_server/default.nix
> @@ -14,33 +13,32 @@
> [...]
> +  propagatedBuildInputs = [
> +    requests
> +    jsonschema
> +    json5
> +    importlib-metadata
> +    babel
> +    jupyter_server
> +  ];

```suggestion
    babel
    jupyter_server
  ] ++ lib.optional (pythonOlder "3.9") importlib-metadata;
```
