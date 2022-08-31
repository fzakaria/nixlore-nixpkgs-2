From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmm: init at 7.7.0
Date: Wed, 31 Aug 2022 09:12:33 +0000
Message-ID: <188970.rc959353134@nixpkgs.nixlore.dev>
In-Reply-To: <188970.rc958841021@nixpkgs.nixlore.dev>
References: <188970@nixpkgs.nixlore.dev> <188970.rc958841021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188970#discussion_r959353134
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openmm/default.nix b/pkgs/development/python-modules/openmm/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    cd python
> +    export OPENMM_INCLUDE_PATH=$out/include
> +    export OPENMM_LIB_PATH=$out/lib
> +    python setup.py build && python setup.py install --prefix=$out
> +  '';
> +
> +  # Needs to explicitly set PYTHONPATH when using.
> +  #pythonImportsCheck = [ "openmm.app" ];

See my initial message in the PR.

>The package works when explicitly setting PYTHONPATH but cannot be imported otherwise. This is also the reason why the pythonImportsCheck is currently commented out. I couldn't figure out what the problem is and appreciate any idea :)
