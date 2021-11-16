From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] online-judge-tools: init at 11.5.1
Date: Tue, 16 Nov 2021 16:45:47 +0000
Message-ID: <146267.rc750468356@nixpkgs.nixlore.dev>
In-Reply-To: <146267.rc750460766@nixpkgs.nixlore.dev>
References: <146267@nixpkgs.nixlore.dev> <146267.rc750460766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146267#discussion_r750468356
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/online-judge-tools/default.nix b/pkgs/tools/misc/online-judge-tools/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    makeWrapperArgs=(
> +      --prefix PATH : ${lib.makeBinPath [ git ]}
> +      --prefix PYTHONPATH : ${
> +        with python3Packages;
> +        python3Packages.makePythonPath [ colorlog jinja2 markdown toml ]
> +      }
> +    )
> +  '';

@jonringer 
These Python modules is not for online-judge-tools, but for [library-checker-problems](https://github.com/yosupo06/library-checker-problems) that online-judge-tools clones and run internally.

First I tried all these dependencies to `propagatedBuildInputs`, but it didn't work.
Is there a smarter way to solve this?
