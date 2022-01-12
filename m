From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce withCFlags
Date: Wed, 12 Jan 2022 12:47:40 +0000
Message-ID: <135533.rc783042794@nixpkgs.nixlore.dev>
In-Reply-To: <135533.rc782815303@nixpkgs.nixlore.dev>
References: <135533@nixpkgs.nixlore.dev> <135533.rc782815303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135533#discussion_r783042794
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -238,4 +238,23 @@ rec {
> [...]
> +     compilerFlags appended and passed to the compiler.
> +
> +     This example would recompile every derivation on the system with
> +     -funroll-loops and -O3 passed to each gcc invocation.
> +
> +     Example:
> +       nixpkgs.overlays = [
> +         (self: super: { stdenv = super.withCFlags { stdenv = super.stdenv; compilerFlags = [ "-funroll-loops" "-O3" ]; }; })

Forgot to do it in the code, but did it in the issue hah. Thanks.
