From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_kmymoney:_5.1.1_=E2=86=92_5.1.3?=
Date: Tue, 02 Aug 2022 13:12:07 +0000
Message-ID: <183973.rc935577346@nixpkgs.nixlore.dev>
In-Reply-To: <183973.patch.d9cc0419c95a@nixpkgs.nixlore.dev>
References: <183973@nixpkgs.nixlore.dev> <183973.patch.d9cc0419c95a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183973#discussion_r935577346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/kmymoney/default.nix b/pkgs/applications/office/kmymoney/default.nix
> @@ -62,6 +63,13 @@ stdenv.mkDerivation rec {
>          ARGS="-E '(reports-chart-test)'" # Test fails, so exclude it for now.
>      '';
>  
> +  # libpython is required by the python interpreter embedded in kmymoney, so we
> +  # need to explicitly tell autoPatchelf about it.
> +  postFixup = ''
> +    patchelf --debug --add-needed libpython3.10.so \

```suggestion
    patchelf --debug --add-needed libpython${python3.pythonVersion}.so \
```
