From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: build from source
Date: Wed, 02 Dec 2020 02:34:40 +0000
Message-ID: <105636.rc533855928@nixpkgs.nixlore.dev>
In-Reply-To: <105636.patch.03e502e6de6b@nixpkgs.nixlore.dev>
References: <105636@nixpkgs.nixlore.dev> <105636.patch.03e502e6de6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105636#discussion_r533855928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
> @@ -13,58 +21,91 @@
> [...]
> +  # See $sourceRoot/gradle/support/fetchDependencies.gradle
> +  postUnpack = with flatFileDependencies; ''
> +    mkdir -p $sourceRoot/flatRepo
> +    ln -s ${dex2jar}/lib/dex2jar/lib/dex-*.jar $sourceRoot/flatRepo/
> +    ln -s ${axmlprinter2} $sourceRoot/flatRepo/AXMLPrinter2.jar
> +    ln -s ${hfsexplorer}/lib/{csframework.jar,hfsx_dmglib.jar,hfsx.jar,iharder-base64.jar} $sourceRoot/flatRepo/
> +
> +    mkdir -p $sourceRoot/Ghidra/Features/GhidraServer/build/

```suggestion
    mkdir -p $sourceRoot/flatRepo $sourceRoot/Ghidra/Features/GhidraServer/build/
    ln -s ${dex2jar}/lib/dex2jar/lib/dex-*.jar $sourceRoot/flatRepo/
    ln -s ${axmlprinter2} $sourceRoot/flatRepo/AXMLPrinter2.jar
    ln -s ${hfsexplorer}/lib/{csframework.jar,hfsx_dmglib.jar,hfsx.jar,iharder-base64.jar} $sourceRoot/flatRepo/

```
