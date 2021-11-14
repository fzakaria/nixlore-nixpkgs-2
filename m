From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.flask_wtf: 0.15.1 -> 1.0.0
Date: Sun, 14 Nov 2021 21:45:03 +0000
Message-ID: <145966.rc748914195@nixpkgs.nixlore.dev>
In-Reply-To: <145966.patch.497cc96f323f@nixpkgs.nixlore.dev>
References: <145966@nixpkgs.nixlore.dev> <145966.patch.497cc96f323f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145966#discussion_r748914195
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ihatemoney/default.nix b/pkgs/development/python-modules/ihatemoney/default.nix
> @@ -132,6 +132,13 @@ buildPythonPackage rec {
> [...]
>    ];
> 
> +  postPatch = ''
> +    # upstream performed the update without needing to patch the code
> +    # the original patch does not apply, sadly
> +    # https://github.com/spiral-project/ihatemoney/pull/912
> +    substituteInPlace setup.cfg --replace "Flask-WTF>=0.14.3,<1" "Flask-WTF>=0.14.3,<2"
> +  '';

comments inside of the code block affect the build. Since there's only one comment I suggest we move it outside of the code block.
```suggestion
  # upstream performed the update without needing to patch the code
  # the original patch does not apply, sadly
  # https://github.com/spiral-project/ihatemoney/pull/912
  postPatch = ''
    substituteInPlace setup.cfg --replace "Flask-WTF>=0.14.3,<1" "Flask-WTF>=0.14.3,<2"
  '';
```
