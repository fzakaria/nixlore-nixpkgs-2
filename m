From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce withCFlags
Date: Tue, 24 Aug 2021 17:52:15 +0000
Message-ID: <135533.rc695074633@nixpkgs.nixlore.dev>
In-Reply-To: <135533.rc694854435@nixpkgs.nixlore.dev>
References: <135533@nixpkgs.nixlore.dev> <135533.rc694854435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135533#discussion_r695074633
X-GitHub-Login: gytis-ivaskevicius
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
> +         (self: super: { stdenv = super.useTheseFlags { stdenv = super.stdenv; compilerFlags = [ "-funroll-loops" "-O3" ]; }; })

Hold on a sec. I am 99.9999999999% sure such o verlay results in infinite recursion :thinking:
