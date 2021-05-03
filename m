From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnixxml: fix build, enable tests, fix cross-compile
Date: Mon, 03 May 2021 15:15:49 +0000
Message-ID: <121533.rc625159092@nixpkgs.nixlore.dev>
In-Reply-To: <121533.patch.64c2e1533a8c@nixpkgs.nixlore.dev>
References: <121533@nixpkgs.nixlore.dev> <121533.patch.64c2e1533a8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121533#discussion_r625159092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnixxml/default.nix b/pkgs/development/libraries/libnixxml/default.nix
> @@ -11,17 +11,36 @@ stdenv.mkDerivation {
>      sha256 = "sha256-HKQnCkO1TDs1e0MDil0Roq4YRembqRHQvb7lK3GAftQ=";
>    };
>  
> -  preConfigure = ''
> +  postPatch = ''
>      ./bootstrap
> +
> +    # Remove test that fails to prevent test failure.

```suggestion
  preConfigure = ''
    ./bootstrap
  '';

  postPatch = ''
    # Remove test that fails to prevent test failure.
```
