From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jep: init at 3.9.1
Date: Wed, 09 Jun 2021 14:16:12 +0000
Message-ID: <124184.rc648351965@nixpkgs.nixlore.dev>
In-Reply-To: <124184.patch.1be939305a88@nixpkgs.nixlore.dev>
References: <124184@nixpkgs.nixlore.dev> <124184.patch.1be939305a88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124184#discussion_r648351965
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jep/default.nix b/pkgs/development/python-modules/jep/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    export PYTHONHOME="${python.withPackages(_: [ numpy ])}"
> +  '';
> +
> +  postFixup = ''
> +    cat <<EOF > $out/bin/jep
> +    #!/bin/sh
> +
> +    export NIX_PYTHONPATH="$out/${python.sitePackages}:\$NIX_PYTHONPATH"

Is there a better way to do this?
Reason for this being there is that the jep python module needs to be on the path for this to work correctly. Without this it breaks when users install this packages using `pythonPackages.jep`
