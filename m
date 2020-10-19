From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.yappi: 1.2.5 -> 1.3.0
Date: Mon, 19 Oct 2020 15:26:25 +0000
Message-ID: <101054.rc507843742@nixpkgs.nixlore.dev>
In-Reply-To: <101054.patch.7b135df47fd4@nixpkgs.nixlore.dev>
References: <101054@nixpkgs.nixlore.dev> <101054.patch.7b135df47fd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101054#discussion_r507843742
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yappi/default.nix b/pkgs/development/python-modules/yappi/default.nix
> @@ -1,18 +1,22 @@
> [...]
>    };
>  
>    patches = [ ./tests.patch ];
> -
> -  checkInputs = [ nose ];
> +  checkInputs = [ gevent ];
> +  checkPhase = ''
> +    ${python}/bin/python run_tests.py

to support alternate python implementations
```suggestion
    ${python.interpreter} run_tests.py
```
