From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Updates 2022-06-01 (was: python3: 3.9 -> 3.10)
Date: Thu, 02 Jun 2022 13:07:21 +0000
Message-ID: <175805.rc887931296@nixpkgs.nixlore.dev>
In-Reply-To: <175805.patch.b31b5f18c794@nixpkgs.nixlore.dev>
References: <175805@nixpkgs.nixlore.dev> <175805.patch.b31b5f18c794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175805#discussion_r887931296
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/webob/default.nix b/pkgs/development/python-modules/webob/default.nix
> @@ -1,25 +1,41 @@
> [...]
> +    pname = "WebOb";
> +    inherit version;
> +    hash = "sha256-tk71FBvlWc+t5EjwRPpFwiYDUe3Lao72t+AMfc7wwyM=";
>    };
>  
> -  propagatedBuildInputs = [ nose pytest ];
> +  propagatedBuildInputs = [
> +    pytestCheckHook

That ~~is~~ was really bad. pytestCheckHook should **never** be propagated since it enforces checks even if doCheck is false.

This is also the root cause of the poetry failure.
