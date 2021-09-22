From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wsgiprox: init at 1.5.2
Date: Wed, 22 Sep 2021 18:22:09 +0000
Message-ID: <138929.rc714200775@nixpkgs.nixlore.dev>
In-Reply-To: <138929.rc713895480@nixpkgs.nixlore.dev>
References: <138929@nixpkgs.nixlore.dev> <138929.rc713895480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138929#discussion_r714200775
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wsgiprox/default.nix b/pkgs/development/python-modules/wsgiprox/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    six
> +    certauth
> +  ];
> +
> +  pythonImportsCheck = [ "wsgiprox" ];
> +
> +  # See https://github.com/webrecorder/wsgiprox/issues/6
> +  doCheck = false;

After replacing `--doctest-module` with `--doctest-modules` in setup.py, removing the https tests and using the checkPhase from 967e8cdde5a2e03d7de3edc236032179d4222781, I'm back to the point where some tests hang indefinitely. I don't find it easy enough to figure out which ones hang and I'd rather not spend any more time on this.
