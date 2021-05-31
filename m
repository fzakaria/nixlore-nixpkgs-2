From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jep: init at 3.9.1
Date: Mon, 31 May 2021 16:59:59 +0000
Message-ID: <124184.rc642602957@nixpkgs.nixlore.dev>
In-Reply-To: <124184.rc642152703@nixpkgs.nixlore.dev>
References: <124184@nixpkgs.nixlore.dev> <124184.rc642152703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124184#discussion_r642602957
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jep/default.nix b/pkgs/development/python-modules/jep/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  buildInputs = [ jre ];
> +  propagatedBuildInputs = optionals numpySupport [ numpy ];
> +
> +  preCheck = optional numpySupport ''
> +    export PYTHONHOME="${python.withPackages(_: [ numpy ])}"
> +  '';
> +
> +  postFixup = ''

I'm not sure.
This thing ends up pointing to the lib directory of the python environment we use as an input https://github.com/ninia/jep/blob/master/src/main/scripts/jep#L15. Instead we need it to point at the lib directory of the current derivation.
I think because of this we will need to rewrite / patch the script anyway, in which case I think this is simpler.
