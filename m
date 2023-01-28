From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.volvooncall: add patch to remove asynctest
Date: Sat, 28 Jan 2023 18:50:37 +0000
Message-ID: <213198.rc1089792005@nixpkgs.nixlore.dev>
In-Reply-To: <213198.patch.a78ac90bfe2c@nixpkgs.nixlore.dev>
References: <213198@nixpkgs.nixlore.dev> <213198.patch.a78ac90bfe2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213198#discussion_r1089792005
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/volvooncall/default.nix b/pkgs/development/python-modules/volvooncall/default.nix
> @@ -1,34 +1,43 @@
> [...]
> +    rev = "refs/tags/v${version}";
>      hash = "sha256-udYvgKj7Rlc/hA86bbeBfnoVRjKkXT4TwpceWz226cU=";
>    };
>  
> +  patches = [
> +    # Remove async, https://github.com/molobrakos/volvooncall/pull/92
> +    (fetchpatch {
> +      name = "remove-asnyc.patch";

```suggestion
    # Remove asynctest, https://github.com/molobrakos/volvooncall/pull/92
    (fetchpatch {
      name = "remove-asnyctest.patch";
```
