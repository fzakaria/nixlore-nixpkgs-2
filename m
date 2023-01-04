From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuifimanager: init at 2.3.4
Date: Wed, 04 Jan 2023 13:16:07 +0000
Message-ID: <208023.rc1061471448@nixpkgs.nixlore.dev>
In-Reply-To: <208023.patch.0092b9bc72e7@nixpkgs.nixlore.dev>
References: <208023@nixpkgs.nixlore.dev> <208023.patch.0092b9bc72e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208023#discussion_r1061471448
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/tuifimanager/default.nix b/pkgs/applications/file-managers/tuifimanager/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    repo = pname;
> +    owner = "GiorgosXou";
> +    rev = "1470b7b7d95fbf05548bbd60c8dacfc7fe4e9407";
> +    sha256 = "sha256-nmfopFxtOE0zN0JOdESCU5ln4wShG6JzpjUXd6uvDgE=";
> +  };

```suggestion
python3Packages.buildPythonApplication rec {
  pname = "tuifimanager";
  version = "2.1.9";
  format = "setuptools";

  src = fetchFromGitHub {
    repo = pname;
    owner = "GiorgosXou";
    rev = "v${version}";
    sha256 = "0i2yvvpmqpv7hwvsn83q16xdr7a0hv30w3jsvf2zxp2z2xr856s4";
  };
```
