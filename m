From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.django-rapyd-modernauth: init at 0.0.4
Date: Sun, 23 Jul 2023 22:52:58 +0000
Message-ID: <237640.rc1271572547@nixpkgs.nixlore.dev>
In-Reply-To: <237640.rc1259876130@nixpkgs.nixlore.dev>
References: <237640@nixpkgs.nixlore.dev> <237640.rc1259876130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237640#discussion_r1271572547
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-rapyd-modernauth/default.nix b/pkgs/development/python-modules/django-rapyd-modernauth/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  };
> +
> +  # Tests are not part of the released package, so we cannot run them
> +  doCheck = true;
> +  checkPhase = ''
> +    echo 'LOG_LEVEL="INFO"' > .env
> +    echo DJANGO_SECRET_KEY="$(base64 /dev/urandom | head -c50)" >> .env
> +    python3 ./testrunner.py

```suggestion
    echo 'LOG_LEVEL="INFO"' > .env
    echo DJANGO_SECRET_KEY="$(base64 /dev/urandom | head -c50)" >> .env
    ${python.interpreter} ./testrunner.py
```
then we want to do this
