From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updog: init at 1.4
Date: Wed, 23 Jun 2021 05:23:25 +0000
Message-ID: <127866.rc656768193@nixpkgs.nixlore.dev>
In-Reply-To: <127866.patch.494ba50fc355@nixpkgs.nixlore.dev>
References: <127866@nixpkgs.nixlore.dev> <127866.patch.494ba50fc355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127866#discussion_r656768193
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/updog/default.nix b/pkgs/tools/networking/updog/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "1.4";
> +
> +  src = python3Packages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "7n/ddjF6eJklo+T79+/zBxSHryebc2W9gxwxsb2BbF4=";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ colorama flask flask-httpauth werkzeug pyopenssl ];

it's starting to wrap around
```suggestion
  propagatedBuildInputs = with python3Packages; [
    colorama
    flask
    flask-httpauth
    werkzeug
    pyopenssl
  ];
```
