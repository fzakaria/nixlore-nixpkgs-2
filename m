From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: use native remove-references-to when cross compiling statically-linked library
Date: Tue, 20 Sep 2022 17:04:43 +0000
Message-ID: <190252.rc975617713@nixpkgs.nixlore.dev>
In-Reply-To: <190252.rc975435500@nixpkgs.nixlore.dev>
References: <190252@nixpkgs.nixlore.dev> <190252.rc975435500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190252#discussion_r975617713
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -154,7 +153,7 @@ let
>      postInstall =
>      (if static then ''
>        # OPENSSLDIR has a reference to self
> -      ${removeReferencesTo}/bin/remove-references-to -t $out $out/lib/*.a
> +      ${buildPackages.removeReferencesTo}/bin/remove-references-to -t $out $out/lib/*.a

Sure, either way is cool with me. A couple of lines down `${buildPackages....}` was used for something else so I just did it this way to keep it consistent.
