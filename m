From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyverilog: init at 1.3.0
Date: Wed, 04 Aug 2021 18:47:47 +0000
Message-ID: <132589.rc682872571@nixpkgs.nixlore.dev>
In-Reply-To: <132589.rc682676731@nixpkgs.nixlore.dev>
References: <132589@nixpkgs.nixlore.dev> <132589.rc682676731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132589#discussion_r682872571
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyverilog/default.nix b/pkgs/development/python-modules/pyverilog/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    pytest-pythonpath
> +  ];
> +
> +  checkPhase = ''
> +    py.test pyverilog tests
> +  '';
> +
> +  PYVERILOG_IVERILOG = "${verilog}/bin/iverilog";

Sure, but setting it here doesn't do much better.

Really, if you want to bind a python _library_ to a binary, your options are limited. Usually people end up digging into the source and patching in a hard-coded path. Perhaps making it _overridable_ by the environment variable if desired.
