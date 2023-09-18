From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: add version tests
Date: Mon, 18 Sep 2023 18:17:23 +0000
Message-ID: <255781.rc1329116655@nixpkgs.nixlore.dev>
In-Reply-To: <255781.patch.0550574c87f3@nixpkgs.nixlore.dev>
References: <255781@nixpkgs.nixlore.dev> <255781.patch.0550574c87f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255781#discussion_r1329116655
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/btop/default.nix b/pkgs/tools/system/btop/default.nix
> @@ -30,6 +32,11 @@ stdenv.mkDerivation rec {
>      ${removeReferencesTo}/bin/remove-references-to -t ${stdenv.cc.cc} $(readlink -f $out/bin/btop)
>    '';
>  
> +  passthru.tests.version = testers.testVersion {
> +    package = btop;
> +    version = "btop version: ${version}";

```suggestion
```
