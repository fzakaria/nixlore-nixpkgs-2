From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_kmymoney:_5.1.1_=E2=86=92_5.1.3?=
Date: Tue, 02 Aug 2022 21:18:33 +0000
Message-ID: <183973.rc936035556@nixpkgs.nixlore.dev>
In-Reply-To: <183973.patch.d9cc0419c95a@nixpkgs.nixlore.dev>
References: <183973@nixpkgs.nixlore.dev> <183973.patch.d9cc0419c95a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183973#discussion_r936035556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/kmymoney/default.nix b/pkgs/applications/office/kmymoney/default.nix
> @@ -38,20 +40,20 @@ stdenv.mkDerivation rec {
> [...]
> -  weboobPythonPath = [ python3Packages.weboob ];
> +  woobPythonPath = [ python3Packages.woob ];
>  
> -  postInstall = ''
> -    buildPythonPath "$weboobPythonPath"
> -    patchPythonScript "$out/share/kmymoney/weboob/kmymoneyweboob.py"
> +  postPatch = ''
> +    buildPythonPath "$woobPythonPath"

```suggestion
    buildPythonPath "${python3.pkgs.woob}"
```
