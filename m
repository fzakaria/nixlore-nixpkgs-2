From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pwntools: add bash completions
Date: Thu, 06 May 2021 17:50:41 +0000
Message-ID: <121907.rc627643675@nixpkgs.nixlore.dev>
In-Reply-To: <121907.rc627610401@nixpkgs.nixlore.dev>
References: <121907@nixpkgs.nixlore.dev> <121907.rc627610401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121907#discussion_r627643675
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
> @@ -58,7 +53,19 @@ buildPythonPackage rec {
> [...]
> +  doCheck = false;
> +
> +  # Upstream has set an upper bound on unicorn because of https://github.com/Gallopsled/pwntools/issues/1538,
> +  # but since that is a niche use case and it requires extra work to get unicorn 1.0.2rc3 to work we relax
> +  # the bound here. Check if this is still necessary when updating!
> +  postPatch = ''
> +    sed -i 's/unicorn>=1.0.2rc1,<1.0.2rc4/unicorn>=1.0.2rc1/' setup.py
> +  '';

Patch stuff first, then build stuff, then install stuff, then check stuff. That's the order in which they are executed (because `buildPythonPackage` turns `checkPhase` into `installCheckPhase`).
