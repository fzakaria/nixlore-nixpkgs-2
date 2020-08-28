From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Fri, 28 Aug 2020 20:06:26 +0000
Message-ID: <95369.rc479511316@nixpkgs.nixlore.dev>
In-Reply-To: <95369.rc476197894@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev> <95369.rc476197894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#discussion_r479511316
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1414,6 +1414,42 @@ self: super: {
> [...]
> +
> +  # Needed by Hasura  1.3.1
> +  dependent-map_0_2_4_0 = super.dependent-map_0_2_4_0.override {
> +    dependent-sum = self.dependent-sum_0_4;
> +  };
> +
> +  # Hasura 1.3.1
> +  graphql-engine = (super.graphql-engine.override {

There is a comment at the top of that file that reads:

```
# This file should only contain packages that are not in ./hackage-packages.nix.
# Attributes in this set should be nothing more than a callPackage call.
# Overrides to these packages should go to either configuration-nix.nix,
# configuration-common.nix or to one of the compiler specific configuration
# files.
```
I assume this is in case it gets to hackage things continue working. Doing the requested changes goes against that comment, should I still do them?
