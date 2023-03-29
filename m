From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.meraki: init at 1.30.0
Date: Wed, 29 Mar 2023 18:19:52 +0000
Message-ID: <222268.rc1152327760@nixpkgs.nixlore.dev>
In-Reply-To: <222268.patch.c15de9948fa6@nixpkgs.nixlore.dev>
References: <222268@nixpkgs.nixlore.dev> <222268.patch.c15de9948fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222268#discussion_r1152327760
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meraki/default.nix b/pkgs/development/python-modules/meraki/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, python3
> +}:
> +
> +with python3.pkgs;
> +
> +buildPythonPackage rec {
> +  pname = "meraki";
> +  version = "1.30.0";

I think we're starting to prefer adding `format` by default for all python packages, so it's probably best to make that explicit here:

```suggestion
  version = "1.30.0";
  format = "setuptools";
```
