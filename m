From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jschema_to_python: fix missing pbr dependency
Date: Wed, 23 Feb 2022 04:32:58 +0000
Message-ID: <161435.rc812552990@nixpkgs.nixlore.dev>
In-Reply-To: <161435.patch.1399e2a2384b@nixpkgs.nixlore.dev>
References: <161435@nixpkgs.nixlore.dev> <161435.patch.1399e2a2384b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161435#discussion_r812552990
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jschema-to-python/default.nix b/pkgs/development/python-modules/jschema-to-python/default.nix
> @@ -15,13 +15,10 @@ buildPythonPackage rec {
> [...]
> -  nativeBuildInputs = [
> -    pbr
> -  ];
> -
>    propagatedBuildInputs = [
>      attrs
>      jsonpickle
> +    pbr

so that people don't move it back
```suggestion
    pbr # not explicitly mentioned as dependencies, but it's imported at runtime
```
