From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] plaso: init at 20230311
Date: Wed, 24 Apr 2024 09:21:09 +0000
Message-ID: <232046.rc1577575314@nixpkgs.nixlore.dev>
In-Reply-To: <232046.patch.9380a7f84dcd@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev> <232046.patch.9380a7f84dcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046#discussion_r1577575314
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/acstore/default.nix b/pkgs/development/python-modules/acstore/default.nix
> @@ -0,0 +1,21 @@
> +{ buildPythonPackage, fetchPypi, lib }:
> +
> +buildPythonPackage rec {
> +  pname = "acstore";
> +
> +  version = "20230226";
> +

Later releases will have a constraint on [Python > 3.8](https://github.com/log2timeline/acstore/blob/20240407/setup.cfg#L25).

```suggestion

  disabled = pythonOlder "3.8";
```
