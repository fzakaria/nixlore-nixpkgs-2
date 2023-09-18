From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: add version tests
Date: Mon, 18 Sep 2023 18:16:59 +0000
Message-ID: <255781.rc1329115718@nixpkgs.nixlore.dev>
In-Reply-To: <255781.patch.ce5238de4a94@nixpkgs.nixlore.dev>
References: <255781@nixpkgs.nixlore.dev> <255781.patch.ce5238de4a94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255781#discussion_r1329115718
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ncdu/default.nix b/pkgs/tools/misc/ncdu/default.nix
> @@ -31,6 +32,11 @@ stdenv.mkDerivation (finalAttrs: {
>      installManPage ncdu.1
>    '';
>  
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +    version = "ncdu ${finalAttrs.version}";

```suggestion
```
