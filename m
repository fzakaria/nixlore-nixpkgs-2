From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Seafile WebDAV extension (dependencies, package, and integration to seafile service)
Date: Sat, 06 Aug 2022 21:59:23 +0000
Message-ID: <171878.rc939579413@nixpkgs.nixlore.dev>
In-Reply-To: <171878.patch.45ed435306d8@nixpkgs.nixlore.dev>
References: <171878@nixpkgs.nixlore.dev> <171878.patch.45ed435306d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171878#discussion_r939579413
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seafobj/default.nix b/pkgs/development/python-modules/seafobj/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    runHook preCheck
> +    PYTHONPATH=$PYTHONPATH:seafobj ${python.interpreter} run_test.py --storage fs
> +    runHook postCheck
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    dest="$out/lib/${python.libPrefix}/site-packages"

something like this should exist:
```suggestion
    dest="$out/${python.sitePackages}"
```
Consider inlining it instead of using a variable.
