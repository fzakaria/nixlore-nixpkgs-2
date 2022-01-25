From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flask-{wtf,admin} fixes
Date: Tue, 25 Jan 2022 11:05:36 +0000
Message-ID: <156188.rc791601114@nixpkgs.nixlore.dev>
In-Reply-To: <156188.rc790328423@nixpkgs.nixlore.dev>
References: <156188@nixpkgs.nixlore.dev> <156188.rc790328423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156188#discussion_r791601114
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-admin/default.nix b/pkgs/development/python-modules/flask-admin/default.nix
> @@ -22,9 +23,16 @@
> [...]
> +  wtforms2 = wtforms.overridePythonAttrs (old: rec {
> +    version = "2.3.3";
> +    src = old.src.override {
> +      inherit version;
> +      sha256 = "81195de0ac94fbc8368abbaf9197b88c4f3ffd6c2719b5bf5fc9da744f3d829c";
> +    };
> +    doCheck = false;
> +  });

so what is the recommended way of updating python packages, if new versions are required? I can imagine, that some projects don't bump their dependencies and break, when new versions of their dependencies get introduced.. Like it happening here? 
Do we wait (indefinitely perhaps) for the project owners to update their code? I can understand @symphorien reasoning here. But to include [pgadmin4](https://github.com/NixOS/nixpkgs/pull/154764) to nixpkgs, the package needs the new version of `wtforms`. I really wouldn't like to wait for `flask-admin`s owner to update their code, so I can use `wtforms` to finally include `pgadmin4` in nixpkgs.
