From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.surt: init at 0.3.1
Date: Wed, 14 Apr 2021 17:47:36 +0000
Message-ID: <119441.rc613453430@nixpkgs.nixlore.dev>
In-Reply-To: <119441.rc613447894@nixpkgs.nixlore.dev>
References: <119441@nixpkgs.nixlore.dev> <119441.rc613447894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119441#discussion_r613453430
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/surt/default.nix b/pkgs/development/python-modules/surt/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    py.test -v --cov surt tests/
> +
> +    runHook postCheck
> +  '';

I just removed `checkPhase` entirely since the extra output is not really needed. But I didn't know about `pytestFlagsArray` before, so thank you.
