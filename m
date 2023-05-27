From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pykep: init at 2.6
Date: Sat, 27 May 2023 14:39:43 +0000
Message-ID: <208683.rc1208021937@nixpkgs.nixlore.dev>
In-Reply-To: <208683.patch.ba503f750d50@nixpkgs.nixlore.dev>
References: <208683@nixpkgs.nixlore.dev> <208683.patch.ba503f750d50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208683#discussion_r1208021937
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pykep/default.nix b/pkgs/development/python-modules/pykep/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +    nativeBuildInputs = [
> +      cmake
> +    ];
> +
> +    buildInputs = [
> +      keplerian_toolbox
> +    ];

Perhaps:

```suggestion
    ];
    passthru = {
      inherit keplerian_toolbox;
    };
```
