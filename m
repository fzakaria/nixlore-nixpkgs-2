From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] radian: init at 0.5.11 and provide radianWrapper
Date: Fri, 17 Sep 2021 01:23:13 +0000
Message-ID: <137555.rc710635810@nixpkgs.nixlore.dev>
In-Reply-To: <137555.patch.66e2632a641e@nixpkgs.nixlore.dev>
References: <137555@nixpkgs.nixlore.dev> <137555.patch.66e2632a641e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137555#discussion_r710635810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/radian/default.nix b/pkgs/development/python-modules/radian/default.nix
> @@ -12,16 +17,30 @@ buildPythonPackage rec {
> [...]
> -    pytest-runner
> +  postPatch = ''
> +    substituteInPlace setup.py --replace '"pytest-runner"' ""
> +  '';
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    coverage

```suggestion
```
please patch out that this is required.
