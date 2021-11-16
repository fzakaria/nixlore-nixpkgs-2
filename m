From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] testEqualDerivation: init
Date: Tue, 16 Nov 2021 13:20:59 +0000
Message-ID: <126718.rc750265472@nixpkgs.nixlore.dev>
In-Reply-To: <126718.rc750238592@nixpkgs.nixlore.dev>
References: <126718@nixpkgs.nixlore.dev> <126718.rc750238592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126718#discussion_r750265472
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/test-equal-derivation.nix b/pkgs/build-support/test-equal-derivation.nix
> @@ -0,0 +1,31 @@
> [...]
> +  such as the presence of an overlay does not cause a cache miss.
> +*/
> +assertion: a: b:
> +let
> +  drvA = builtins.unsafeDiscardOutputDependency a.drvPath or (throw "testEqualDerivation second argument must be a package");
> +  drvB = builtins.unsafeDiscardOutputDependency b.drvPath or (throw "testEqualDerivation third argument must be a package");
> +  name =
> +    if a?name

No, this would suggest that `name` is a variable.
