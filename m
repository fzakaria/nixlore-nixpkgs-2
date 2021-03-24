From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylint-flask-sqlalchemy: init at 0.2.0
Date: Wed, 24 Mar 2021 22:51:31 +0000
Message-ID: <115358.rc600925383@nixpkgs.nixlore.dev>
In-Reply-To: <115358.rc589109152@nixpkgs.nixlore.dev>
References: <115358@nixpkgs.nixlore.dev> <115358.rc589109152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115358#discussion_r600925383
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylint-flask-sqlalchemy/default.nix b/pkgs/development/python-modules/pylint-flask-sqlalchemy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +  checkInputs = [ pytest ];
> +
> +  checkPhase = ''
> +    pytest tests/test_plugin.py
> +  '';
> +
> +  doCheck = false; # Tests don't seem to work

This is the output of pytest: https://gist.github.com/NomisIV/aa6adc3c78571428f0ff4178c95bd54e
It looks like the pylint plugin doesn't work, so I'm guessing the plugin itself isn't imported when testing. I'm unsure whether this is caused by the nixos build tools or if the tests are broken. The plugin did work the last time I tried it though.
