From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce withCFlags
Date: Tue, 24 Aug 2021 10:15:37 +0000
Message-ID: <135533.rc694715071@nixpkgs.nixlore.dev>
In-Reply-To: <135533.patch.ef335865917f@nixpkgs.nixlore.dev>
References: <135533@nixpkgs.nixlore.dev> <135533.patch.ef335865917f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135533#discussion_r694715071
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -238,4 +238,23 @@ rec {
> [...]
> +     -funroll-loops and -O3 passed to each gcc invocation.
> +
> +     Example:
> +       nixpkgs.overlays = [
> +         (self: super: { stdenv = super.useTheseFlags { stdenv = super.stdenv; compilerFlags = [ "-funroll-loops" "-O3" ]; }; })
> +       ];
> +  */
> +  useTheseFlags = { stdenv, compilerFlags }:

Maybe?
```suggestion
  withCFlags = { stdenv, compilerFlags }:
```
