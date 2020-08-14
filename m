From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: Use args ? attr for passthru (closes #94246)
Date: Fri, 14 Aug 2020 23:45:24 +0000
Message-ID: <94251.rc470907013@nixpkgs.nixlore.dev>
In-Reply-To: <94251.rc470902753@nixpkgs.nixlore.dev>
References: <94251@nixpkgs.nixlore.dev> <94251.rc470902753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94251#discussion_r470907013
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -59,14 +59,14 @@ in
>  , benchmarkDepends ? [], benchmarkHaskellDepends ? [], benchmarkSystemDepends ? [], benchmarkFrameworkDepends ? []
>  , testTarget ? ""

There isn't corresponding lines at the end for them like there were for the ones I changed
```
// optionalAttrs (checkPhase != "")     { inherit checkPhase; }
```
that ties their evaluation to that of the keys of the attribute set.

That is, as it was, you can pass an error expression for them and still be able to access basic derivation values like `name`. This wasn't true for the ones I changed. With the change it now is also.
