From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd 2.095.1 -> 2.096.1
Date: Sun, 30 May 2021 01:47:31 +0000
Message-ID: <124758.rc642005008@nixpkgs.nixlore.dev>
In-Reply-To: <124758.patch.d7d8972abd1a@nixpkgs.nixlore.dev>
References: <124758@nixpkgs.nixlore.dev> <124758.patch.d7d8972abd1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124758#discussion_r642005008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/sourcebuild.nix b/pkgs/development/compilers/dmd/sourcebuild.nix
> @@ -0,0 +1,173 @@
> [...]
> +      substituteInPlace phobos/std/socket.d --replace "foreach (name; names)" "names = []; foreach (name; names)"
> +  '';
> +
> +  nativeBuildInputs = [ makeWrapper unzip which gdb git ]
> +
> +  ++ lib.optional stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [
> +    Foundation
> +  ]);

```suggestion
  nativeBuildInputs = [ makeWrapper unzip which gdb git ]
    ++ lib.optionals stdenv.hostPlatform.isDarwin [ Foundation ];
```

please inherit the Foundation framework instead of using darwin as an inputs.
