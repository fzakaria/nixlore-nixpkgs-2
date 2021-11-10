From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nfd: init at 0.7.1
Date: Wed, 10 Nov 2021 03:07:27 +0000
Message-ID: <144010.rc746214547@nixpkgs.nixlore.dev>
In-Reply-To: <144010.patch.47087065bcbc@nixpkgs.nixlore.dev>
References: <144010@nixpkgs.nixlore.dev> <144010.patch.47087065bcbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144010#discussion_r746214547
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nfd/default.nix b/pkgs/servers/nfd/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  doCheck = true;
> +  checkPhase = ''
> +    build/unit-tests-core
> +    # build/unit-tests-daemon # 3 tests fail
> +    build/unit-tests-rib
> +    build/unit-tests-tools
> +  '';

```suggestion
  checkPhase = ''
    runHook preCheck
    build/unit-tests-core
    # build/unit-tests-daemon # 3 tests fail
    build/unit-tests-rib
    build/unit-tests-tools
    runHook postCheck
  '';
```

Be sure to always run pre/post hooks when overriding phases
