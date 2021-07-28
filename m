From: "balodja" <balodja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.1
Date: Wed, 28 Jul 2021 22:12:36 +0000
Message-ID: <131741.rc678687666@nixpkgs.nixlore.dev>
In-Reply-To: <131741.rc678224553@nixpkgs.nixlore.dev>
References: <131741@nixpkgs.nixlore.dev> <131741.rc678224553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131741#discussion_r678687666
X-GitHub-Login: balodja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,153 @@
> [...]
> +
> +      # The reproduction of build_fmucontainer.py:
> +      cmake -S fmpy/fmucontainer -B fmpy/fmucontainer/${platform}
> +      cmake --build fmpy/fmucontainer/${platform} --config Release
> +
> +      # The reproduction of build_remoting.py
> +      cmake -S remoting -B remoting/linux64 -D RPCLIB=${rpclib}
> +      cmake --build remoting/linux64 --config Release

Added cmakeFlags in those invocations. With a bit of a hack, but it should be OK.
