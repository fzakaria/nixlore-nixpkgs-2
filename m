From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-cryptography: init at 1.1
Date: Thu, 25 Aug 2022 23:12:46 +0000
Message-ID: <188316.rc955490141@nixpkgs.nixlore.dev>
In-Reply-To: <188316.patch.0f1a17e1a6f9@nixpkgs.nixlore.dev>
References: <188316@nixpkgs.nixlore.dev> <188316.patch.0f1a17e1a6f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188316#discussion_r955490141
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-cryptography/default.nix b/pkgs/development/python-modules/django-cryptography/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    django-appconf
> +  ];
> +
> +  pythonImportsCheck = [ "django_cryptography" ];
> +
> +  checkPhase = ''
> +    python ./runtests.py
> +  '';

```suggestion
  checkPhase = ''
    runHook preCheck
    ${python.interpreter} ./runtests.py
    runHook postCheck
  '';
```
