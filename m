From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackages: Fix postPatch phase.
Date: Thu, 07 Jan 2021 16:37:56 +0000
Message-ID: <89531.rc553443239@nixpkgs.nixlore.dev>
In-Reply-To: <89531.patch.3175169a63c4@nixpkgs.nixlore.dev>
References: <89531@nixpkgs.nixlore.dev> <89531.patch.3175169a63c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89531#discussion_r553443239
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -119,7 +120,8 @@ stdenv.mkDerivation (args // {
>    # After unpacking and applying patches, check that the Cargo.lock matches our
>    # src package. Note that we do this after the patchPhase, because the
>    # patchPhase may create the Cargo.lock if upstream has not shipped one.
> -  postPatch = (args.postPatch or "") + stdenv.lib.optionalString validateCargoDeps ''
> +  postPatch = stdenv.lib.optionalString validateCargoDeps ''
> +    ${userPostPatch}

```suggestion
    ${args.postPatch or ""}
```

I think that should work.
