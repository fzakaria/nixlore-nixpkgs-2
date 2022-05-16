From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Mon, 16 May 2022 11:27:42 +0000
Message-ID: <161098.rc873613951@nixpkgs.nixlore.dev>
In-Reply-To: <161098.patch.d4c902319f23@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev> <161098.patch.d4c902319f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#discussion_r873613951
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/source-types.nix b/lib/source-types.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  mkSourceType = sourceTypeDeclaration: let
> +    applyDefaults = sourceType: defaultSourceType // sourceType;
> +  in lib.pipe sourceTypeDeclaration [
> +    applyDefaults
> +  ];
> +in mkSourceType tset) {

I find that that is a convoluted way to say:

```suggestion
let
  defaultSourceType = tname: {
    shortName = tname;
    isSource = false;
  };
in lib.mapAttrs (tname: tset: defaultSourceType tname // tset) {
```
 Let's add additional complexity when we need it!
