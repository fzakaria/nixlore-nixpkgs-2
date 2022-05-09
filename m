From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] strictdoc: init at 0.0.26
Date: Mon, 09 May 2022 21:29:50 +0000
Message-ID: <163964.rc868484458@nixpkgs.nixlore.dev>
In-Reply-To: <163964.rc867977800@nixpkgs.nixlore.dev>
References: <163964@nixpkgs.nixlore.dev> <163964.rc867977800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163964#discussion_r868484458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textx/default.nix b/pkgs/development/python-modules/textx/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace setup.cfg --replace "click >=7.0, <8.0" "click >=7.0"
> +  '';
> +
> +  # Many import errors.
> +  doCheck = false;

Can you try executing the tests with pytest or whatever software upstream is using? If that does not help please add a comment like:

```suggestion
  # fails with many similar errors like:
  # ModuleNotFoundError: No module named 'textx.six.scoping'
  doCheck = false;
```
