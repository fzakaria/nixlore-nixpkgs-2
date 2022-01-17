From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sentinels: init at 1.0.0
Date: Mon, 17 Jan 2022 23:37:05 +0000
Message-ID: <155418.rc786332565@nixpkgs.nixlore.dev>
In-Reply-To: <155418.patch.0a85191a3ba3@nixpkgs.nixlore.dev>
References: <155418@nixpkgs.nixlore.dev> <155418.patch.0a85191a3ba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155418#discussion_r786332565
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sentinels/default.nix b/pkgs/development/python-modules/sentinels/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, fetchPypi
> +, setuptools
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sentinels";
> +  version = "1.0.0";

```suggestion
  version = "1.0.0";

  disabled = pythonOlder "3.5";
```

see https://github.com/vmalloc/sentinels/blob/develop/setup.py#L8
