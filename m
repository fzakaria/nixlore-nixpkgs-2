From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger2beancount: 2.1 -> 2.5
Date: Tue, 16 Feb 2021 04:07:55 +0000
Message-ID: <113255.rc576536822@nixpkgs.nixlore.dev>
In-Reply-To: <113255@nixpkgs.nixlore.dev>
References: <113255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113255#discussion_r576536822
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger/default.nix b/pkgs/applications/office/ledger/default.nix
> @@ -27,11 +25,12 @@ stdenv.mkDerivation rec {
> [...]
> -  # by default, it will query the python interpreter for it's sitepackages location
> -  # however, that would write to a different nixstore path, pass our own sitePackages location
> +  # By default, it will query the python interpreter for its sitepackages location.
> +  # However, that would write to a different nixstore path; pass our own sitePackages location
>    prePatch = lib.optionalString usePython ''
> -    substituteInPlace src/CMakeLists.txt \
> -      --replace 'DESTINATION ''${Python_SITEARCH}' 'DESTINATION "${python.sitePackages}"'
> +    echo substituteInPlace src/CMakeLists.txt \

```suggestion
    substituteInPlace src/CMakeLists.txt \
```
