From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-ansible: 2.2.4 -> 3.0.0
Date: Tue, 02 May 2023 17:55:58 +0000
Message-ID: <228427.rc1182869364@nixpkgs.nixlore.dev>
In-Reply-To: <228427.patch.04635513649f@nixpkgs.nixlore.dev>
References: <228427@nixpkgs.nixlore.dev> <228427.patch.04635513649f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228427#discussion_r1182869364
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-ansible/default.nix b/pkgs/development/python-modules/pytest-ansible/default.nix
> @@ -4,31 +4,51 @@
> [...]
> +    substituteInPlace tests/conftest.py inventory \
> +      --replace '/usr/bin/env' '${coreutils}/bin/env'
>    '';
>  
> -  nativeCheckInputs =  [ pytestCheckHook coverage ];
> -  propagatedBuildInputs = [ ansible-core ];
> +  buildInputs = [
> +    pytest

How I could know it was missing ? pythonImportsCheck Did help ? Does it also check for propagatedBuildInputs the docs wasn't clear
