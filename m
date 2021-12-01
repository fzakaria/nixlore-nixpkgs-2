From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.servefile: init at 0.5.3
Date: Wed, 01 Dec 2021 03:06:15 +0000
Message-ID: <147307.rc759819999@nixpkgs.nixlore.dev>
In-Reply-To: <147307.patch.9ec60f810df8@nixpkgs.nixlore.dev>
References: <147307@nixpkgs.nixlore.dev> <147307.patch.9ec60f810df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147307#discussion_r759819999
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/servefile/default.nix b/pkgs/development/python-modules/servefile/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ pyopenssl ];
> +
> +  checkInputs = [ pytestCheckHook requests ];
> +  # Test attempts to connect to a port on localhost which fails in nix build
> +  # environment.
> +  disabledTests = [ "test_abort_download" ];

```suggestion
  disabledTests = [ "test_abort_download" ];
```

need to add two more:
```
       > FAILED tests/test_servefile.py::test_https - requests.exceptions.ConnectionEr...
       > FAILED tests/test_servefile.py::test_https_big_download - requests.exceptions...
