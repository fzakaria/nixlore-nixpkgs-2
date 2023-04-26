From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fusesoc: init at 1.12.0
Date: Wed, 26 Apr 2023 23:08:27 +0000
Message-ID: <215001.rc1178477792@nixpkgs.nixlore.dev>
In-Reply-To: <215001.patch.601006e6ba3f@nixpkgs.nixlore.dev>
References: <215001@nixpkgs.nixlore.dev> <215001.patch.601006e6ba3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215001#discussion_r1178477792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/okonomiyaki/default.nix b/pkgs/development/python-modules/okonomiyaki/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  checkInputs = [ hypothesis mock packaging testfixtures ];
> +
> +  src = fetchFromGitHub {
> +    owner = "enthought";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-eWCOuGtdjBGThAyu15aerclkSWC593VGDPHJ98l30iY=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "enthought";
    repo = pname;
    rev = version;
    hash = "sha256-eWCOuGtdjBGThAyu15aerclkSWC593VGDPHJ98l30iY=";
  };

  propagatedBuildInputs = [ distro attrs jsonschema six zipfile2 ];

  postPatch = ''
    substituteInPlace runtimes/tests/test_runtime.py \
      --replace 'runtime_info = PythonRuntime.from_running_python()' 'raise unittest.SkipTest() #'
   '';

  checkInputs = [ hypothesis mock packaging testfixtures ];

```
