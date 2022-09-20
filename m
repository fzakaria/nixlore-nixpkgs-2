From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: use native remove-references-to when cross compiling statically-linked library
Date: Tue, 20 Sep 2022 14:24:04 +0000
Message-ID: <190252.rc975435500@nixpkgs.nixlore.dev>
In-Reply-To: <190252.patch.e5f50e0b2db4@nixpkgs.nixlore.dev>
References: <190252@nixpkgs.nixlore.dev> <190252.patch.e5f50e0b2db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190252#discussion_r975435500
X-GitHub-Login: SuperSandro2000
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

```suggestion
      remove-references-to -t $out $out/lib/*.a
```
Why can't we add it to nativeBuildInputs?
