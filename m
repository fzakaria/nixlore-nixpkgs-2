From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby-modules/bundler-env: Replace makeWrapper with makeBinaryWrapper to make bundled ruby apps work on macOS
Date: Tue, 08 Mar 2022 16:15:35 +0000
Message-ID: <161298.rc821829131@nixpkgs.nixlore.dev>
In-Reply-To: <161298.patch.a734cbbd5d1f@nixpkgs.nixlore.dev>
References: <161298@nixpkgs.nixlore.dev> <161298.patch.a734cbbd5d1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161298#discussion_r821829131
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundled-common/default.nix b/pkgs/development/ruby-modules/bundled-common/default.nix
> @@ -118,7 +118,7 @@ let
>  
>        wrappedRuby = stdenv.mkDerivation {
>          name = "wrapped-ruby-${pname'}";
> -        nativeBuildInputs = [ makeWrapper ];
> +        nativeBuildInputs = [ makeBinaryWrapper ];

```suggestion
        nativeBuildInputs = if stdenv.isDarwin [ makeBinaryWrapper ] else [ makeWrapper ];
```

I don't think we should convert all wrappers to binary ones just because Darwin is to limited to support basic things. If we would do it, debugging on Linux could become a bit of a pain sometimes. The [wrapper includes the inputs](https://github.com/NixOS/nixpkgs/blob/master/pkgs%2Fbuild-support%2Fsetup-hooks%2Fmake-binary-wrapper.sh#L315-L329) but I don't want to think about the edge cases and possible breakages right now.
