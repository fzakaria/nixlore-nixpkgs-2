From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-modules: simplify overriding
Date: Wed, 04 May 2022 23:54:47 +0000
Message-ID: <171586.c1118034256@nixpkgs.nixlore.dev>
In-Reply-To: <171586@nixpkgs.nixlore.dev>
References: <171586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171586#issuecomment-1118034256
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I'm just too tired and I'm not seeing it but neither are used in `go-modules` derivation so I'm not really following.

No worries. `finalTags` and `finalAllowGoReference` specifically are not used in `go-modules`, but they are used when constructing the attributes needed by the mkDerivation call for the package itself. For instance:

```
GOFLAGS = lib.optionals (!finalProxyVendor) [ "-mod=vendor" ]
      ++ lib.optionals (!finalAllowGoReference) [ "-trimpath" ];
```

and

```
... ''${tags:+-tags=${lib.concatStringsSep "," finalTags}} ...
```


> Rather than introducing more complexity to address the non-default use case maybe we should try to find another approach that would hopefully be simpler even if it is a rewrite of `buildGoModule`

I don't mind that but don't have any ideas. The standard way to override a derivation via an overlay is:

```
myPackage = prev.myPackage.overrideAttrs(oldAttrs: {
  src = ...;
  ...
});
```

which breaks completely when `myPackage` is a Go module and `src` and `vendorSha256` need to be overridden. It's possible to introduce ~new arguments to `buildGoModule`~ new attributes on the derivation that are the override hooks for these, but to me there is a desirable simplicity in overriding these packages through `overrideAttrs` like all other Nix packages.
