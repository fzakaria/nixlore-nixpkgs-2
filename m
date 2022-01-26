From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flask-{wtf,admin} fixes
Date: Wed, 26 Jan 2022 13:12:11 +0000
Message-ID: <156188.rc792620745@nixpkgs.nixlore.dev>
In-Reply-To: <156188.rc790328423@nixpkgs.nixlore.dev>
References: <156188@nixpkgs.nixlore.dev> <156188.rc790328423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156188#discussion_r792620745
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

Maybe we don't have to have an override here. As mentioned [here](https://github.com/flask-admin/flask-admin/issues/2215#issuecomment-1021519097), a new release is on its way and will probably be published this weekend. I just tested the current master branch of `flask-admin` and it works like a charm with `wtforms` Version 3.
