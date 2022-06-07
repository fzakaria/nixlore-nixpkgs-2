From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: make available for use on x86_64-darwin
Date: Tue, 07 Jun 2022 13:13:06 +0000
Message-ID: <176661.rc891208203@nixpkgs.nixlore.dev>
In-Reply-To: <176661.patch.25ccd71ff83a@nixpkgs.nixlore.dev>
References: <176661@nixpkgs.nixlore.dev> <176661.patch.25ccd71ff83a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176661#discussion_r891208203
X-GitHub-Login: SuperSandro2000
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

If we want to use this in nixpkgs I would suggest the following points.
- be very careful. I think mixing SDKs could easily backfire and we need to carefully test this to make sure we don't break everything.
- Can we add this to top level to make sure all packages use the same overrides? It would also make updating easier in case we discover bugs and need to change things later. This would mean we move this to top-level or darwin packages and remove the nix code here.
