From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.invocations: init at 2.6.0
Date: Sun, 27 Mar 2022 20:43:49 +0000
Message-ID: <165911.rc835960071@nixpkgs.nixlore.dev>
In-Reply-To: <165911.rc835921347@nixpkgs.nixlore.dev>
References: <165911@nixpkgs.nixlore.dev> <165911.rc835921347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165911#discussion_r835960071
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/releases/default.nix b/pkgs/development/python-modules/releases/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "semantic_version<2.7" "semantic_version"
> +  '';
> +
> +  propagatedBuildInputs = [ semantic-version sphinx ];
> +
> +  # No tests...

You're right, my mistake! There's no clear way to run them however. There's a bug report for this upstream here: https://github.com/bitprophet/releases/issues/95.
