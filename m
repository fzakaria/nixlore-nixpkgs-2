From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add output `wheel`
Date: Tue, 11 May 2021 15:23:06 +0000
Message-ID: <122573.rc630279109@nixpkgs.nixlore.dev>
In-Reply-To: <122573.patch.2637bbac6063@nixpkgs.nixlore.dev>
References: <122573@nixpkgs.nixlore.dev> <122573.patch.2637bbac6063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122573#discussion_r630279109
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -169,10 +169,13 @@ let
>      # Python packages built through cross-compilation are always for the host platform.
>      disallowedReferences = lib.optionals (python.stdenv.hostPlatform != python.stdenv.buildPlatform) [ python.pythonForBuild ];
>  
> +    outputs = [ "out" ] ++ (lib.optionals (! dontUsePipInstall) [ "wheel" ]);

```suggestion
    outputs = [ "out" ] ++ lib.optionals (!dontUsePipInstall) [ "wheel" ];
```
