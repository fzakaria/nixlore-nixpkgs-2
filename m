From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.twilio: unbreak
Date: Sun, 09 May 2021 17:59:52 +0000
Message-ID: <122349.rc628923022@nixpkgs.nixlore.dev>
In-Reply-To: <122349.patch.ca6c026bbad5@nixpkgs.nixlore.dev>
References: <122349@nixpkgs.nixlore.dev> <122349.patch.ca6c026bbad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122349#discussion_r628923022
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/twilio/default.nix b/pkgs/development/python-modules/twilio/default.nix
> @@ -22,6 +22,15 @@ buildPythonPackage rec {
>      sha256 = "sha256-vVJuuPxVyOqnplPYrjCjIm5IyIFZvsCMoDLrrHpHK+4=";
>    };
>  
> +  # Remove overly strict version contraints
> +  prePatch = ''
> +    substituteInPlace setup.py --replace \
> +      "PyJWT == 1.7.1" "PyJWT"

According to https://github.com/twilio/twilio-python/pull/560 breaks PYJWT > 2.0 the existing AccessToken functionality,
