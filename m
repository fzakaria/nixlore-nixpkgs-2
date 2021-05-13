From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.twilio: unbreak
Date: Thu, 13 May 2021 14:42:54 +0000
Message-ID: <122349.rc631863738@nixpkgs.nixlore.dev>
In-Reply-To: <122349.rc628923022@nixpkgs.nixlore.dev>
References: <122349@nixpkgs.nixlore.dev> <122349.rc628923022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122349#discussion_r631863738
X-GitHub-Login: IvarWithoutBones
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

My bad, i clearly did not look into this one enough. I'll close the PR for now.
