From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fusesoc: init at 1.12.0
Date: Fri, 12 May 2023 15:04:21 +0000
Message-ID: <215001.rc1192492631@nixpkgs.nixlore.dev>
In-Reply-To: <215001.rc1186929888@nixpkgs.nixlore.dev>
References: <215001@nixpkgs.nixlore.dev> <215001.rc1186929888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215001#discussion_r1192492631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/okonomiyaki/default.nix b/pkgs/development/python-modules/okonomiyaki/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  propagatedBuildInputs = [ distro attrs jsonschema six zipfile2 ];
> +
> +  postPatch = ''
> +    substituteInPlace okonomiyaki/runtimes/tests/test_runtime.py \
> +      --replace 'runtime_info = PythonRuntime.from_running_python()' 'raise unittest.SkipTest() #'
> +  '';
> +
> +  checkInputs = [ hypothesis mock packaging testfixtures ];

It should probably be done in preCheck and if there is no argument that should work.
