From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.adafruit-nrfutil: init at 0.5.3.post17
Date: Wed, 22 Jun 2022 12:09:51 +0000
Message-ID: <178558.rc903662551@nixpkgs.nixlore.dev>
In-Reply-To: <178558.patch.057f09bd385e@nixpkgs.nixlore.dev>
References: <178558@nixpkgs.nixlore.dev> <178558.patch.057f09bd385e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178558#discussion_r903662551
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adafruit-nrfutil/default.nix b/pkgs/development/python-modules/adafruit-nrfutil/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, ecdsa
> +, behave
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "adafruit-nrfutil";
> +  version = "0.5.3.post16";
> +

I suggest to disable the module on older Python releases which are EOL as the chance is very low that somebody will test the module.

```suggestion
  version = "0.5.3.post16";
  format = "setuptools";

  disabled = pythonOlder "3.7";
```
