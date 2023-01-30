From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add a bunch of riscv-related packages
Date: Mon, 30 Jan 2023 03:46:14 +0000
Message-ID: <213222.rc1090150473@nixpkgs.nixlore.dev>
In-Reply-To: <213222.patch.76234cdad5f2@nixpkgs.nixlore.dev>
References: <213222@nixpkgs.nixlore.dev> <213222.patch.76234cdad5f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213222#discussion_r1090150473
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/okonomiyaki/default.nix b/pkgs/development/python-modules/okonomiyaki/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "okonomiyaki";
> +  version = "1.3.2";
> +
> +  propagatedBuildInputs = [ distro attrs jsonschema six zipfile2 ];
> +
> +  preCheck = "sed 's/runtime_info = PythonRuntime.from_running_python()/raise unittest.SkipTest() #/' -i /build/source/okonomiyaki/runtimes/tests/test_runtime.py";

substituteInPlace should be used
