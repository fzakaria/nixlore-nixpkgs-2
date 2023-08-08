From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add python-modules/re-wx 0.0.10
Date: Tue, 08 Aug 2023 17:22:04 +0000
Message-ID: <206829.rc1287437815@nixpkgs.nixlore.dev>
In-Reply-To: <206829.patch.8719deafec64@nixpkgs.nixlore.dev>
References: <206829@nixpkgs.nixlore.dev> <206829.patch.8719deafec64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206829#discussion_r1287437815
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/re-wx/default.nix b/pkgs/development/python-modules/re-wx/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    checkPhase = ''
> +      # py.test tests/test_components/test_gauge.py # ModuleNotFoundError: No module named 'pip._vendor.contextlib2'
> +      # py.test tests/test_components/test_staticbitmap.py # ModuleNotFoundError: No module named 'pip._vendor.contextlib2'
> +      # py.test tests/test_components/test_textctrl.py # SystemExit: Unable to access the X Display
> +      py.test tests/test_create_element.py
> +      # py.test tests/test_nested_components.py # SystemExit: Unable to access the X Display
> +      # py.test tests/test_widgets.py # SystemExit: Unable to access the X Display
> +    '';

please use [pytestCheckHook](https://nixos.org/manual/nixpkgs/stable/#using-pytestcheckhook) instead
