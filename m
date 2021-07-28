From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.1
Date: Wed, 28 Jul 2021 04:56:52 +0000
Message-ID: <131741.rc677972678@nixpkgs.nixlore.dev>
In-Reply-To: <131741.patch.6ff611ce4106@nixpkgs.nixlore.dev>
References: <131741@nixpkgs.nixlore.dev> <131741.patch.6ff611ce4106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131741#discussion_r677972678
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +      # The reproduction of build_remoting.py
> +      cmake -S remoting -B remoting/linux64 -D RPCLIB=${rpclib}
> +      cmake --build remoting/linux64 --config Release
> +    '';
> +
> +  # Some of tests are supposed to be failing in upstream, so we don't use
> +  # them for package verification at the moment.
> +  doCheck = false;

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
