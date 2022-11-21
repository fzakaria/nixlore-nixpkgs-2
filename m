From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] austin, austin-python, austin-tui: init
Date: Mon, 21 Nov 2022 19:43:25 +0000
Message-ID: <198825.rc1028453818@nixpkgs.nixlore.dev>
In-Reply-To: <198825.rc1027039255@nixpkgs.nixlore.dev>
References: <198825@nixpkgs.nixlore.dev> <198825.rc1027039255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198825#discussion_r1028453818
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/austin/default.nix b/pkgs/development/tools/profiling/austin/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    pytest
> +  ];
> +
> +  doCheck = true;
> +
> +  checkPhase = ''
> +    NIX_HARDENING_ENABLE="" NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -fPIC" \
> +      pytest -k "not test_cli_permissions"

> I could `export` in preCheckPhase

```
preCheck = ''
  export NIX_HARDENING_ENABLE=""
  export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -fPIC"
'';
```

> then the environment leaks to everything running later in the derivation

That is not a problem. I don't think there is running anything after checkPhase. So tests do not modify $out.
