From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add goDeps handling to go-modules.
Date: Tue, 04 Aug 2020 07:13:32 +0000
Message-ID: <94585.rc464846534@nixpkgs.nixlore.dev>
In-Reply-To: <94585.patch.12905151e1c1@nixpkgs.nixlore.dev>
References: <94585@nixpkgs.nixlore.dev> <94585.patch.12905151e1c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94585#discussion_r464846534
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -53,7 +56,46 @@ let
> [...]
> +          inherit (goDep.fetch) url rev sha256;
> +        }
> +      else if goDep.fetch.type == "FromGitHub" then
> +        fetchFromGitHub {
> +          inherit (goDep.fetch) owner repo rev sha256;
> +        }
> +      else abort "Unrecognized package fetch type: ${goDep.fetch.type}";
> +    };

I was wondering we could not just accept file that is called with `callPackage`.
The file would have all required fetchers in its header:

```
{ fetchgit, fetchhg }: {
   "github.com/foo" = fetchgit { ... };
   "somehost.com/foo" = fetchhg {};
}
```

Advantage is better extensibility. And we could replace/patch dependencies by its go path.
The patching could be even done with a global override file so it does not need to be done per package.

If we want to apply patches it might be with a global override file it might be beneficial to also have the version number/revision. 
```
{ fetchgit, fetchhg }: [
   { path = "github.com/foo"; src = fetchgit { ... }; version = "1.0.0"; };
]
```

We could not just apply patches but also add extra build dependencies like `pkg-config` or c libraries in a globally maintained override file:

```
{ sqlite, pkg-config }: {
   "github.com/foo" = { version }: {
      patches = lib.optional (lib.versionOlder version "0.9") []; 
      buildInputs = [ sqlite ];  
      nativeBuildInputs = [ pkg-config ];
   };
}
```

This is similar to https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/gem-config/default.nix#L63
