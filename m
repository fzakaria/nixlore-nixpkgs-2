From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-cryptography: init at 1.1
Date: Thu, 25 Aug 2022 23:13:20 +0000
Message-ID: <188316.rc955490336@nixpkgs.nixlore.dev>
In-Reply-To: <188316.patch.0f1a17e1a6f9@nixpkgs.nixlore.dev>
References: <188316@nixpkgs.nixlore.dev> <188316.patch.0f1a17e1a6f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188316#discussion_r955490336
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-cryptography/default.nix b/pkgs/development/python-modules/django-cryptography/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "1.1";
> +  disabled = pythonOlder "3.7";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "georgemarshall";
> +    repo = "django-cryptography";
> +    rev = version;

```suggestion
    rev = "refs/tags/${version}";
```

Prevents branch vs tag confusion.
