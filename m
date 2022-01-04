From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seahub: init at 8.0.8
Date: Tue, 04 Jan 2022 00:32:01 +0000
Message-ID: <153388.rc777767158@nixpkgs.nixlore.dev>
In-Reply-To: <153388.patch.62741c1df92d@nixpkgs.nixlore.dev>
References: <153388@nixpkgs.nixlore.dev> <153388.patch.62741c1df92d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153388#discussion_r777767158
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seahub/default.nix b/pkgs/applications/networking/seahub/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  installPhase = ''
> +    cp -dr --no-preserve='ownership' . $out/
> +    wrapProgram $out/manage.py \
> +      --prefix PYTHONPATH : "$PYTHONPATH:$out/thirdpart:"
> +  '';
> +
> +  passthru = {
> +    pythonPath = python3.pkgs.makePythonPath propagatedBuildInputs;

```suggestion
    inherit python;
    pythonPath = python3.pkgs.makePythonPath propagatedBuildInputs;
```
