From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pushbullet: add missing dependency
Date: Fri, 07 May 2021 21:08:16 +0000
Message-ID: <122080.rc628527326@nixpkgs.nixlore.dev>
In-Reply-To: <122080.patch.b18029900478@nixpkgs.nixlore.dev>
References: <122080@nixpkgs.nixlore.dev> <122080.patch.b18029900478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122080#discussion_r628527326
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pushbullet/default.nix b/pkgs/development/python-modules/pushbullet/default.nix
> @@ -11,13 +17,16 @@ buildPythonPackage rec {
> [...]
> -    PUSHBULLET_API_KEY="" py.test -k "not test_e2e and not test_auth"
> +  preCheck = ''
> +    export PUSHBULLET_API_KEY=""
>    '';
> +  checkInputs = [ pytestCheckHook ];
> +  disabledTests = [
> +    "test_e2e"
> +    "test_auth"

```suggestion
    "test_auth_fail"
    "test_auth_success"
    "test_decryption"
```
