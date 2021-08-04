From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyverilog: init at 1.3.0
Date: Wed, 04 Aug 2021 14:53:08 +0000
Message-ID: <132589.rc682693610@nixpkgs.nixlore.dev>
In-Reply-To: <132589.rc682676731@nixpkgs.nixlore.dev>
References: <132589@nixpkgs.nixlore.dev> <132589.rc682676731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132589#discussion_r682693610
X-GitHub-Login: trepetti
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

So this is something I'm a bit confused about. It is a runtime dependency for the library. Had pyverilog been a standalone binary application, I would probably consider `makeWrapper`. The issue is without an abspath, the library won't work as desired. The alternative would be to leave it up to any program which uses the library to set, but I think this is more self-contained. Wouldn't exporting an environment variable in one of the pre phases only have a scope local to the build itself?
