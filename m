From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Mon, 22 Feb 2021 17:25:48 +0000
Message-ID: <113661.rc580437957@nixpkgs.nixlore.dev>
In-Reply-To: <113661.rc579324691@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev> <113661.rc579324691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#discussion_r580437957
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/versions.nix b/lib/versions.nix
> @@ -35,15 +40,69 @@ rec {
> [...]
>  
> +  /* Get string of the first n parts of a version string.
> +
> +    Example:
> +    - truncate 2 "1.2.3-stuff"
> +      => "1.2"
> +    - truncate 4 "1.2.3-stuff"
> +      => "1.2.3.stuff"

Well, the pitfall of this truncation function follows from the implementation of `builtins.splitVersion`, which has the following behaviour 
```nix
builtins.splitVersion "1.2.3-stuff" == [ "1" "2" "3" "stuff" ]
```
In the same way the current (in nixpkgs master branch) `majorMinor` implementation satisfies the following:
```nix
lib.versions.majorMinor "1.2-stuff" == "1.2"
lib.versions.majorMinor "1-stuff" == "1.stuff"
```
I merely abstracted away the body of the function to generalize it to `majorMinorPatch`.

I agree this is not intuitive, but that's the best I can do that does not break compatibility and extends the current library quite uniformly.
