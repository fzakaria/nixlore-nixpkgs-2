From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytmx: 3.22.0 -> 3.24.0
Date: Wed, 13 Jan 2021 09:54:19 +0000
Message-ID: <109259.rc556394985@nixpkgs.nixlore.dev>
In-Reply-To: <109259.rc556382457@nixpkgs.nixlore.dev>
References: <109259@nixpkgs.nixlore.dev> <109259.rc556382457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109259#discussion_r556394985
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytmx/default.nix b/pkgs/development/python-modules/pytmx/default.nix
> @@ -1,21 +1,25 @@
> [...]
>    };
>  
>    propagatedBuildInputs = [ pygame pyglet pysdl2 six ];
>  
>    checkPhase = ''
> -    python -m unittest tests.pytmx.test_pytmx
> +    # Change into the test directory due to a relative resource path.
> +    cd tests/pytmx

Thanks for your feedback. I tried the `pytestCheckHook` thingy, but was not able to run the test from within the test directory. Switching directories within `preCheck` seems to confuse `pytest`.

Thus, I applied your other suggestions.
