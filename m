From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubico-piv-tool: 2.2.1 -> 2.3.0
Date: Sat, 10 Sep 2022 20:32:57 +0000
Message-ID: <190066.rc967700020@nixpkgs.nixlore.dev>
In-Reply-To: <190066.rc967691249@nixpkgs.nixlore.dev>
References: <190066@nixpkgs.nixlore.dev> <190066.rc967691249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190066#discussion_r967700020
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yubico-piv-tool/default.nix b/pkgs/tools/misc/yubico-piv-tool/default.nix
> @@ -4,11 +4,11 @@
> [...]
> -  version = "2.2.1";
> +  version = "2.3.0";
>  
>    src = fetchurl {
>      url = "https://developers.yubico.com/yubico-piv-tool/Releases/yubico-piv-tool-${version}.tar.gz";
> -    sha256 = "sha256-t+3k3cPW4x3mey4t3NMZsitAzC4Jc7mGbQUqdUSTsU4=";
> +    hash = "sha256-oCoS2VRdHvehuZhgbYm3tlWl9aFDdzbPUdsIP4dvVak=";
>    };

Thanks for the review.

Fixed the location of `postPatch` as you suggested.

But are you sure it should come after `src`?
Because `nix run github:jtojnar/nixpkgs-hammering yubico-piv-tool` told me to move the `postPatch` after `configureFlags`:

```
When evaluating attribute ‘yubico-piv-tool’:
warning: attribute-ordering
The lists of dependencies, including the attribute “nativeBuildInputs” should preferably come before attributes for overriding default phases’ “postPatch” attribute in the expression.

Near /home/aroussel/src/nixpkgs/pkgs/tools/misc/yubico-piv-tool/default.nix:14:3:
   |
14 |   postPatch = ''
   |   ^
Near /home/aroussel/src/nixpkgs/pkgs/tools/misc/yubico-piv-tool/default.nix:18:3:
   |
18 |   nativeBuildInputs = [ pkg-config cmake gengetopt ];
   |   ^
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-ordering.md
```

?
