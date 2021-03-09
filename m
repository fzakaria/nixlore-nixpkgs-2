From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nose-timer: 1.0.0 -> 1.0.1, python3Packages.parameterized: 0.7.5 -> 0.8.1
Date: Tue, 09 Mar 2021 16:18:37 +0000
Message-ID: <115524.rc590515156@nixpkgs.nixlore.dev>
In-Reply-To: <115524.patch.c07c5375fd40@nixpkgs.nixlore.dev>
References: <115524@nixpkgs.nixlore.dev> <115524.patch.c07c5375fd40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115524#discussion_r590515156
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nose-timer/default.nix b/pkgs/development/python-modules/nose-timer/default.nix
> @@ -1,20 +1,39 @@
> [...]
>    };
>  
>    propagatedBuildInputs = [ nose ];
>  
> +  checkInputs = [
> +    mock
> +    parameterized
> +    pytestCheckHook

While this does work the project does not use pytest for its tests. Please migrated to nose.

https://github.com/mahmoudimus/nose-timer/blob/9091924926c1e28d37b754730e96a4306614bbbe/tox.ini#L13-L18
