From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stratis-cli: init at 3.2.0
Date: Wed, 24 Aug 2022 06:12:14 +0000
Message-ID: <186940.rc953386714@nixpkgs.nixlore.dev>
In-Reply-To: <186940.rc952976424@nixpkgs.nixlore.dev>
References: <186940@nixpkgs.nixlore.dev> <186940.rc952976424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186940#discussion_r953386714
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbus-python-client-gen/default.nix b/pkgs/development/python-modules/dbus-python-client-gen/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-nSzxT65WHBVct5pGHmIAHJXftd0tKZeK/argN+V9xcs=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    into-dbus-python
> +    dbus-python
> +  ];
> +

to add on this 

Would you please use `pytestCheckHook` instead? This is a bit more nix friendly, and also ensures that tests are run as part of a build.

More information can be found on the [pytestCheckHook](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook) section of the manual.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
