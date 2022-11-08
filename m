From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] skytemple: 1.3.10 -> 1.4.7
Date: Tue, 08 Nov 2022 08:21:21 +0000
Message-ID: <200020.rc1016274562@nixpkgs.nixlore.dev>
In-Reply-To: <200020.patch.102ee94b2de8@nixpkgs.nixlore.dev>
References: <200020@nixpkgs.nixlore.dev> <200020.patch.102ee94b2de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200020#discussion_r1016274562
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/range-typed-integers/default.nix b/pkgs/development/python-modules/range-typed-integers/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, pytestCheckHook }:
> +
> +buildPythonPackage rec {
> +  pname = "range-typed-integers";
> +  version = "1.0.1";

Only Python > 3.8 is [supported](https://github.com/theCapypara/range-typed-integers/blob/1.0.1/pyproject.toml#L6).

```suggestion
  version = "1.0.1";
  format = "pyproject";

  disabled = pythonOlder "3.8";
```
