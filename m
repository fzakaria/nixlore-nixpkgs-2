From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.flask-migrate: fix build
Date: Thu, 23 Sep 2021 21:21:31 +0000
Message-ID: <138415.rc715164301@nixpkgs.nixlore.dev>
In-Reply-To: <138415.patch.38d1ee33e999@nixpkgs.nixlore.dev>
References: <138415@nixpkgs.nixlore.dev> <138415.patch.38d1ee33e999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138415#discussion_r715164301
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-migrate/default.nix b/pkgs/development/python-modules/flask-migrate/default.nix
> @@ -1,25 +1,47 @@
> [...]
> -    export LANG="en_US.UTF-8"
> +  checkInputs = [
> +    flask_script
> +  ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    ${python.interpreter} -m unittest discover

Is there a reason we can't use pytestCheckHook here?
