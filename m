From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Jan 2026 12:52:31 +0000
Message-ID: <216245.rc2686290897@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.7a3e9ef2a175@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.7a3e9ef2a175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2686290897
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/howdy/package.nix b/pkgs/by-name/ho/howdy/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +  postInstall = ''
> +    # install dlib data
> +    rm -rf $out/share/dlib-data/*
> +    ${concatStrings (
> +      mapAttrsToList (n: v: ''
> +        bzip2 -dc ${v} > $out/share/dlib-data/${n}.dat
> +      '') finalAttrs.passthru.data

Using `.finalPackage` is important. I renamed the `.data` attribute to `.dlibModels` as also suggested downwards, so that it is clearer what data is it exactly.

```suggestion
      '') finalAttrs.finalPackage.passthru.data
```
