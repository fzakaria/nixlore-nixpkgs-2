From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bundlewrap: init at 4.15.0
Date: Wed, 26 Oct 2022 19:43:49 +0000
Message-ID: <197904.rc1006118489@nixpkgs.nixlore.dev>
In-Reply-To: <197904.patch.21a214fa9e8c@nixpkgs.nixlore.dev>
References: <197904@nixpkgs.nixlore.dev> <197904.patch.21a214fa9e8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197904#discussion_r1006118489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bundlewrap/default.nix b/pkgs/development/python-modules/bundlewrap/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pythonImportsCheck = [ pname ];
> +
> +  checkInputs = [ pytest ];
> +
> +  checkPhase = ''
> +    # only unit tests as integration tests need a OpenSSH client/server setup
> +    py.test tests/unit
> +  '';

```suggestion
  pytestFlagsArray = [
    # only unit tests as integration tests need a OpenSSH client/server setup
    "tests/unit"
  ];
```
