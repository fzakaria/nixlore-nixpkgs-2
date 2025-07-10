From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 11.0.0 -> 12.0.0
Date: Thu, 10 Jul 2025 12:39:23 +0000
Message-ID: <229356.rc2197624455@nixpkgs.nixlore.dev>
In-Reply-To: <229356.rc2197513606@nixpkgs.nixlore.dev>
References: <229356@nixpkgs.nixlore.dev> <229356.rc2197513606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229356#discussion_r2197624455
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
> @@ -106,6 +97,9 @@ buildPythonPackage rec {
>    '';
>  
>    pytestFlagsArray = [
> +    # A couple of tests are missing fixture imports, luckily pytest offers a
> +    # clean solution.
> +    "--fixtures pyarrow/tests/conftest.py"

After commenting out the line, I'm seeing test failures/errors in
- pyarrow/tests/test_fs.py
- pyarrow/tests/test_orc.py
- pyarrow/tests/test_substrait.py
- pyarrow/tests/test_types.py
- pyarrow/tests/test_udf.py

Most tests in the above files still pass.
