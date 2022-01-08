From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cylp: init at 0.91.4
Date: Sat, 08 Jan 2022 22:21:00 +0000
Message-ID: <154026.rc780712743@nixpkgs.nixlore.dev>
In-Reply-To: <154026.rc780708335@nixpkgs.nixlore.dev>
References: <154026@nixpkgs.nixlore.dev> <154026.rc780708335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154026#discussion_r780712743
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cylp/default.nix b/pkgs/development/python-modules/cylp/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  checkInputs = [ pytestCheckHook ];
> +  pythonImportsCheck = [ "cylp" ];
> +  pytestFlagsArray = [ "-s" ];
> +
> +  preCheck = ''
> +    cd cylp/tests
> +    rm __init__.py

I'm not entirely sure, but pytest gets confused with the local imports, since the tests are inside the source directory, if i don't do this.
