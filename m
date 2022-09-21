From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: use native remove-references-to when cross compiling statically-linked library
Date: Wed, 21 Sep 2022 14:36:30 +0000
Message-ID: <190252.rc976594952@nixpkgs.nixlore.dev>
In-Reply-To: <190252.rc975435500@nixpkgs.nixlore.dev>
References: <190252@nixpkgs.nixlore.dev> <190252.rc975435500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190252#discussion_r976594952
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

Oh duh. I didn't even look at what it was being used for. My bad. Thanks!
