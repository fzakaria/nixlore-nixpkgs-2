From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipx: init at 0.15.5.0
Date: Mon, 24 Aug 2020 23:47:38 +0000
Message-ID: <96151.rc475971627@nixpkgs.nixlore.dev>
In-Reply-To: <96151.patch.1a173275016b@nixpkgs.nixlore.dev>
References: <96151@nixpkgs.nixlore.dev> <96151.patch.1a173275016b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96151#discussion_r475971627
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "13z032i8r9f6d09hssvyjpxjacb4wgms5bh2i37da2ili9bh72m6";
> +  };
> +
> +  propagatedBuildInputs = [ userpath argcomplete packaging ];
> +
> +  postPatch = ''

please add comment about why this is necessary and when i can be removed
```suggestion
  # avoid inconclusive venv assertion, see https://github.com/pipxproject/pipx/pull/477
  # remove after PR is merged
  postPatch = ''
```
