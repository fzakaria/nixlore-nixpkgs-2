From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydeck: init at 0.7.0
Date: Sun, 26 Sep 2021 21:12:17 +0000
Message-ID: <139542.rc716262518@nixpkgs.nixlore.dev>
In-Reply-To: <139542.rc716234310@nixpkgs.nixlore.dev>
References: <139542@nixpkgs.nixlore.dev> <139542.rc716234310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139542#discussion_r716262518
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydeck/default.nix b/pkgs/development/python-modules/pydeck/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "0.7.0";
> +
> +  src = pkgs.python3Packages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "1zi0gqzd0byj16ja74m2dm99a1hmrlhk26y0x7am07vb1d8lvvsy";
> +  };
> +
> +  doCheck = false; #can't find pytest

```
  checkInputs = [ pytestCheckHook pandas ];
  # tries to start a jupyter server
  disabledTests = [ "test_nbconvert" ];
```

does it for me. Think `test_nbconvert` will probably be too painful to get working inside nix's sandbox.
