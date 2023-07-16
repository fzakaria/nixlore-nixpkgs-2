From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-youtube: init at 0.9.0
Date: Sun, 16 Jul 2023 22:33:19 +0000
Message-ID: <242567.rc1264757041@nixpkgs.nixlore.dev>
In-Reply-To: <242567.rc1264754706@nixpkgs.nixlore.dev>
References: <242567@nixpkgs.nixlore.dev> <242567.rc1264754706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242567#discussion_r1264757041
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-youtube/default.nix b/pkgs/development/python-modules/python-youtube/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  pythonImportsCheck = [ "pyyoutube" ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    responses
> +    pytest
> +    pytest-cov

Do you have an advise on how to disable that flag as it is set in [`pytest.ini` upstream](https://github.com/sns-sdks/python-youtube/blob/master/pytest.ini)?

```console
       > ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
       > __main__.py: error: unrecognized arguments: --cov=pyyoutube --cov-report
       >   inifile: /build/source/pytest.ini
       >   rootdir: /build/source
       > /nix/store/blpvf60m29q02c0lc5fyhim30ma4y1vv-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
```
