From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems/parse.nix: mkSkeletonFromList: improve error message
Date: Thu, 30 May 2024 18:28:07 +0000
Message-ID: <211213.rc1621256494@nixpkgs.nixlore.dev>
In-Reply-To: <211213.patch.64e845e2012f@nixpkgs.nixlore.dev>
References: <211213@nixpkgs.nixlore.dev> <211213.patch.64e845e2012f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211213#discussion_r1621256494
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -413,7 +413,7 @@ rec {
>    mkSkeletonFromList = l: {
>      "1" = if elemAt l 0 == "avr"
>        then { cpu = elemAt l 0; kernel = "none"; abi = "unknown"; }
> -      else throw "Target specification with 1 components is ambiguous";
> +      else throw "system string '${lib.concatStringsSep "-" l}' with 1 components is ambiguous";

```suggestion
      else throw "system string '${lib.concatStringsSep "-" l}' with 1 component is ambiguous";
```
