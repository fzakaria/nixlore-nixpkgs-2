From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP pythonPackages.pypdftk: init at 0.4
Date: Tue, 14 Jul 2020 23:30:08 +0000
Message-ID: <89941.rc454702939@nixpkgs.nixlore.dev>
In-Reply-To: <89941.rc450449888@nixpkgs.nixlore.dev>
References: <89941@nixpkgs.nixlore.dev> <89941.rc450449888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89941#discussion_r454702939
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdftk/default.nix b/pkgs/development/python-modules/pypdftk/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  #buildInputs = [ glibcLocales ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} test.py
> +  '';
> +
> +  # Tests broken on Python 3.x
> +  doCheck = !(isPy3k);

I wanted to evaluate this for something today and used this expression as a base. I got pypdftk and the tests working in python 3, so I think these lines can be cut. There are a few leaps to getting the tests working from here, but I'm going to make a general comment on the issue with what I found so that it doesn't get hidden if/when this is marked resolved.
