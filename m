From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sat, 05 Mar 2022 22:52:16 +0000
Message-ID: <162624.rc820155889@nixpkgs.nixlore.dev>
In-Reply-To: <162624.patch.64225de6ffa7@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.patch.64225de6ffa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r820155889
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/social-auth-app-django/default.nix b/pkgs/development/python-modules/social-auth-app-django/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "b6e3132ce087cdd6e1707aeb1b588be41d318408fcf6395435da0bc6fe9a9795";
> +  };
> +
> +  propagatedBuildInputs = [
> +    social-auth-core
> +  ];
> +
> +  doCheck = false; # tests can't be run, due to the requirement of a working/configured django env

```suggestion
  checkInputs = [
    django
  ];
  
  checkPhase = ''
    ${python.interpreter} -m django test --settings="test.settings"
  '';
```

This is how I usually test django apps.
