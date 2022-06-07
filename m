From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: make available for use on x86_64-darwin
Date: Tue, 07 Jun 2022 20:12:57 +0000
Message-ID: <176661.rc891668749@nixpkgs.nixlore.dev>
In-Reply-To: <176661.rc891208203@nixpkgs.nixlore.dev>
References: <176661@nixpkgs.nixlore.dev> <176661.rc891208203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176661#discussion_r891668749
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -60,3 +60,34 @@ Some common issues when packaging software for Darwin:
> [...]
> +        stdenv;
> +      xcbuild_11_0 = xcbuild.override { stdenv = stdenv_11_0; };
> +    in
> +    stdenv_11_0.mkDerivation {
> +      buildInputs = [ AppKit Foundation ];
> +      nativeBuildInputs = [ xcbuild_11_0 ];
> +      # ...
> +    }

After discussing it with @toonn on Matrix, I pushed an update that adds a `stdenv` attribute to the 11.0 SDK attribute.
