From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: add build for JNI libraries
Date: Wed, 22 Sep 2021 20:40:28 +0000
Message-ID: <138894.rc714294236@nixpkgs.nixlore.dev>
In-Reply-To: <138894.patch.447e08c3dad8@nixpkgs.nixlore.dev>
References: <138894@nixpkgs.nixlore.dev> <138894.patch.447e08c3dad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138894#discussion_r714294236
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/sleuthkit/default.nix b/pkgs/tools/system/sleuthkit/default.nix
> @@ -17,17 +55,34 @@ stdenv.mkDerivation rec {
> [...]
> +    cp -r ${rdeps}/bindings/java/lib source/bindings/java
> +    chmod -R 755 source/bindings/java
> +    mkdir -p source/case-uco/java
> +    cp -r ${rdeps}/case-uco/java/lib source/case-uco/java
> +    chmod -R 755 source/case-uco/java
> +    mkdir -p $IVY_HOME
> +    cp -r ${rdeps}/lib $IVY_HOME
> +    chmod -R 755 $IVY_HOME

```suggestion
    mkdir -p source/{bindings,case-uco}/java $IVY_HOME
    cp -r ${rdeps}/bindings/java/lib source/bindings/java
    chmod -R 755 source/bindings/java
    cp -r ${rdeps}/case-uco/java/lib source/case-uco/java
    chmod -R 755 source/case-uco/java
    cp -r ${rdeps}/lib $IVY_HOME
    chmod -R 755 $IVY_HOME
```
