From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/parse.nix: mkSkeletonFromList: improve readability
Date: Fri, 04 Nov 2022 19:49:29 +0000
Message-ID: <180964.rc1014416977@nixpkgs.nixlore.dev>
In-Reply-To: <180964.patch.36a566b78fe4@nixpkgs.nixlore.dev>
References: <180964@nixpkgs.nixlore.dev> <180964.patch.36a566b78fe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180964#discussion_r1014416977
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -407,27 +407,29 @@ rec {
> [...]
> +      # cpu-kernel-environment
> +      if elemAt l 1 == "linux" ||
> +         elem (elemAt l 2) ["eabi" "eabihf" "elf" "gnu"]
> +      then {
> +        cpu    = elemAt l 0;
> +        kernel = elemAt l 1;
> +        abi    = elemAt l 2;
> +      } // lib.optionalAttrs (elemAt l 1 != "linux") {

```suggestion
```
I think you discovered a bug :) I don't see why that shouldn't just be unconditional. Still, you did such a meticulus job trying to preserve behavior I am fine if you do this behavior in a subsequent PR.
