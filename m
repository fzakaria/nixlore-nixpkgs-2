From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zipstream-ng: init at 1.3.4
Date: Tue, 22 Mar 2022 10:34:36 +0000
Message-ID: <165249.rc832017739@nixpkgs.nixlore.dev>
In-Reply-To: <165249.patch.01162a6ccffa@nixpkgs.nixlore.dev>
References: <165249@nixpkgs.nixlore.dev> <165249.patch.01162a6ccffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165249#discussion_r832017739
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zipstream-ng/default.nix b/pkgs/development/python-modules/zipstream-ng/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, fetchFromGitHub
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "zipstream-ng";
> +  version = "1.3.4";
> +

No support for [older Python releases](https://github.com/pR0Ps/zipstream-ng/blob/master/setup.py#L39). 

```suggestion

  disabled = pythonOlder "3.7";
```

My suggestion is to set it to 3.7 as everything else is EOL.
