From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] online-judge-tools: init at 11.5.1
Date: Tue, 16 Nov 2021 16:37:58 +0000
Message-ID: <146267.rc750460766@nixpkgs.nixlore.dev>
In-Reply-To: <146267@nixpkgs.nixlore.dev>
References: <146267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146267#discussion_r750460766
X-GitHub-Login: jonringer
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

```suggestion
    makeWrapperArgs = [
      "--prefix PATH : ${lib.makeBinPath [ git ]}"
    ];
```

The python path is already exported by `buildPythonXXX`
