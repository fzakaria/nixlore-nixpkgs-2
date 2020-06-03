From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgme: Don't reference gcc-unwrapped
Date: Wed, 03 Jun 2020 16:11:56 +0000
Message-ID: <89324.rc434688136@nixpkgs.nixlore.dev>
In-Reply-To: <89324.patch.cf657dc584e2@nixpkgs.nixlore.dev>
References: <89324@nixpkgs.nixlore.dev> <89324.patch.cf657dc584e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89324#discussion_r434688136
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/libgme/default.nix b/pkgs/development/libraries/audio/libgme/default.nix
> @@ -21,4 +21,12 @@ in stdenv.mkDerivation {
>    };
>  
>    buildInputs = [ cmake ];
> +
> +  # It used to reference it, in the past, but thanks to the postFixup hook, now
> +  # it doesn't
> +  disallowedReferences = [ gcc-unwrapped ];

You could also use `stdenv.cc.cc` to get your hands onto the unwrapped compiler. A bit clearer in my opinion and in theory doesn't depend on knowing what stdenv variant is being used (default stdenv, `gcc8Stdenv`, `clangStdenv` etc.).
