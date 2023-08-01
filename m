From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctest: fix build with clang 16
Date: Tue, 01 Aug 2023 04:20:46 +0000
Message-ID: <243547.rc1280093029@nixpkgs.nixlore.dev>
In-Reply-To: <243547.patch.8bde04060ae8@nixpkgs.nixlore.dev>
References: <243547@nixpkgs.nixlore.dev> <243547.patch.8bde04060ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243547#discussion_r1280093029
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/doctest/default.nix b/pkgs/development/libraries/doctest/default.nix
> @@ -11,6 +11,14 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-hotO6QVpPn8unYTaQHFgi40A3oLUd++I3aTe293e4Aw=";
>    };
>  
> +  patches = [
> +    # Suppress unsafe buffer usage warnings with clang 16, which are treated as errors due to `-Werror`.
> +    (fetchpatch {
> +      url = "https://github.com/doctest/doctest/pull/768.patch";

```suggestion
      url = "https://github.com/doctest/doctest/commit/9336c9bd86e3fc2e0c36456cad8be3b4e8829a22.patch";
```

The pull request can change, so it's better to use a rev.
verify that the hash is still the same.
