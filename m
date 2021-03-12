From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ipfshttpclient: 0.4.2.post1 -> 0.7.0, rename from ipfsapi
Date: Fri, 12 Mar 2021 01:01:56 +0000
Message-ID: <115984.rc592838042@nixpkgs.nixlore.dev>
In-Reply-To: <115984.patch.a3c2706c6767@nixpkgs.nixlore.dev>
References: <115984@nixpkgs.nixlore.dev> <115984.patch.a3c2706c6767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115984#discussion_r592838042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipfshttpclient/default.nix b/pkgs/development/python-modules/ipfshttpclient/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +      --replace 'VERSION_MAXIMUM   = "0.7.0"' \
> +                'VERSION_MAXIMUM   = "0.9.0"'
> +  '';
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    python3 -X utf8 test/run-tests.py

```suggestion
    ${python.interpreter} -X utf8 test/run-tests.py
```

Otherwise it might break with pypy or python2 (theoretically).
