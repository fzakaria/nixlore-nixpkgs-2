From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pass-secret-service: init at unstable-2020-04-12
Date: Fri, 06 Nov 2020 11:13:34 +0000
Message-ID: <102764.rc518685071@nixpkgs.nixlore.dev>
In-Reply-To: <102764.rc518664280@nixpkgs.nixlore.dev>
References: <102764@nixpkgs.nixlore.dev> <102764.rc518664280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102764#discussion_r518685071
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypass/default.nix b/pkgs/development/python-modules/pypass/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    substituteAllInPlace pypass/passwordstore.py
> +    substituteAllInPlace pypass/tests/test_command.py
> +    substituteAllInPlace pypass/tests/test_passwordstore.py
> +  '' + stdenv.lib.optionalString (pythonAtLeast "3.4") ''
> +    substituteInPlace requirements.txt --replace "enum34" ""
> +  '';
> +
> +  buildInputs = [ pbr ];

Thanks, fixed!
