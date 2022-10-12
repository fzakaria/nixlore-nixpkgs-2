From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pyqt6-webengine: init
Date: Wed, 12 Oct 2022 05:16:44 +0000
Message-ID: <194833.rc993005495@nixpkgs.nixlore.dev>
In-Reply-To: <194833.patch.c6c52c521f50@nixpkgs.nixlore.dev>
References: <194833@nixpkgs.nixlore.dev> <194833.patch.c6c52c521f50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194833#discussion_r993005495
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -94,14 +116,15 @@ in mkDerivationWith python3Packages.buildPythonApplication rec {
> [...]
>      done
> -    install -Dm644 icons/qutebrowser.svg \
> +    install -Dm644 ${if isQt6 then "qutebrowser/" else ""}icons/qutebrowser.svg \
>          "$out/share/icons/hicolor/scalable/apps/qutebrowser.svg"
>  
>      # Install scripts
>      sed -i "s,/usr/bin/,$out/bin/,g" scripts/open_url_in_instance.sh
> +    ${if isQt6 then "rm -rf scripts/{testbrowser,dev}" else ""}

```suggestion
    ${lib.optionalString isQt6 "rm -rf scripts/{testbrowser,dev}"}
```
