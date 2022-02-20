From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/13]_libxml2:_2.9.12_=E2=86=92_2.9.13?=
Date: Sun, 20 Feb 2022 15:31:01 +0000
Message-ID: <161071.rc810642937@nixpkgs.nixlore.dev>
In-Reply-To: <161071.patch.cb8aaea8fd5f@nixpkgs.nixlore.dev>
References: <161071@nixpkgs.nixlore.dev> <161071.patch.cb8aaea8fd5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161071#discussion_r810642937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
> @@ -65,25 +79,29 @@ stdenv.mkDerivation rec {
>      (lib.withFeatureAs pythonSupport "python" python)
>    ];
>  
> +  installFlags = lib.optionals pythonSupport [
> +    "pythondir=\"${placeholder "py"}/lib/${python.libPrefix}/site-packages\""

```suggestion
    "pythondir=\"${placeholder "py"}/${python.sitePackages}/\""
```
