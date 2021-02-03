From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.markdown2: 2.3.6 -> 2.4.0
Date: Wed, 03 Feb 2021 18:31:35 +0000
Message-ID: <111676.rc569649219@nixpkgs.nixlore.dev>
In-Reply-To: <111676.patch.4de5194950dd@nixpkgs.nixlore.dev>
References: <111676@nixpkgs.nixlore.dev> <111676.patch.4de5194950dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111676#discussion_r569649219
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdown2/default.nix b/pkgs/development/python-modules/markdown2/default.nix
> @@ -1,15 +1,23 @@
> [...]
> +    rev = "${version}";
> +    sha256 = "sha256:03qmf087phpj0h9hx111k4r5pkm48dhb61mqhp1v75gd09k0z79z";
>    };
>  
> +  checkInputs = [ pygments ];
> +
> +  checkPhase = ''
> +    python ./test/test.py

to support alternative python interpreters such as pypy
```suggestion
    ${python.interpreter} ./test/test.py
```
