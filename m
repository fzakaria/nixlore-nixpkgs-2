From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.telegraph: init at 2.1.0
Date: Mon, 05 Sep 2022 18:37:56 +0000
Message-ID: <189887.rc963087313@nixpkgs.nixlore.dev>
In-Reply-To: <189887.patch.991d1aa0a80b@nixpkgs.nixlore.dev>
References: <189887@nixpkgs.nixlore.dev> <189887.patch.991d1aa0a80b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189887#discussion_r963087313
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/telegraph/default.nix b/pkgs/development/python-modules/telegraph/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "fqN7yHCNo/42aCfKv9k77Fi2+ggM1l3sf7X5coUiVpA=";
> +  };
> +
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [
> +    requests
> +  ];

`httpx` is an option [dependency](https://github.com/python273/telegraph/blob/master/setup.py#L44-L46). "17.27.2.3.2. Optional extra dependencies" in the manual.

```
  passthru.optional-dependencies = {
   aio  = [
      httpx
    ];
  };
```
