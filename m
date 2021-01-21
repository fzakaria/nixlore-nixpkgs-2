From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remctl: init at 3.17
Date: Thu, 21 Jan 2021 15:21:30 +0000
Message-ID: <110336.rc561965470@nixpkgs.nixlore.dev>
In-Reply-To: <110336.rc561885253@nixpkgs.nixlore.dev>
References: <110336@nixpkgs.nixlore.dev> <110336.rc561885253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110336#discussion_r561965470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/remctl/default.nix b/pkgs/development/python-modules/remctl/default.nix
> @@ -0,0 +1,12 @@
> [...]
> +  inherit (pkgs.remctl) pname version meta;
> +  src = pkgs.remctl.pythonsrc;
> +  postPatch = ''
> +    sed -i '/install_requires/d' setup.py
> +  '';
> +  buildInputs = [ pkgs.remctl ];
> +  checkInputs = [ pytest pytestrunner ];
> +  propagatedBuildInputs = if (!isPy3k) then [ typing ] else [ ];

I confused it with isPy27 which is practically the same.
