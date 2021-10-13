From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.typical: init at 2.7.9
Date: Wed, 13 Oct 2021 15:26:43 +0000
Message-ID: <141515.rc728188245@nixpkgs.nixlore.dev>
In-Reply-To: <141515.patch.4e2839f091ec@nixpkgs.nixlore.dev>
References: <141515@nixpkgs.nixlore.dev> <141515.patch.4e2839f091ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141515#discussion_r728188245
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/future-typing/default.nix b/pkgs/development/python-modules/future-typing/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    # Fetch from github since pypi version do not have tests dir
> +    owner = "PrettyWood";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-PsClzTzJREyjSfru2omv6g8aOx/P6XfYcOfTOoddqU4=";
> +  };
> +
> +  checkInputs = with python3.pkgs; [ pytestCheckHook typing-extensions ];

```suggestion
  checkInputs = [
    pytestCheckHook
    typing-extensions
  ];
```

Since the arguments are directly available after being passed in via the argument list.
