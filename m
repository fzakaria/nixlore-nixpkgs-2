From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Thu, 07 Jan 2021 14:55:43 +0000
Message-ID: <108562.rc553378032@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc552651642@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc552651642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r553378032
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/mk-octave-derivation.nix b/pkgs/development/interpreters/octave/mk-octave-derivation.nix
> @@ -0,0 +1,69 @@
> [...]
> +    src = src;
> +
> +    OCTAVE_HISTFILE = "/dev/null";
> +
> +    dontUnpack = true;
> +
> +    nativeBuildInputs = [
> +      octave

> What warrants a comment?

In general, `nativeBuildInputs` is different then `buildInputs`. I don't know how to best explain this, but this makes a difference when we consider cross compiling. Currently, you don't differentiate between the octave derivation that should be used on the "host" platform and the "build" platform. This is not that significant since our octave is anyway only for x86_64 I think, but we might want to compose things in a way that if nixpkgs will gain support for compiling octave on other platforms, the `octave.pkgs` will be able to be cross compiled. IIRC octave has support for cross compiling upstream.

I'm not suggesting with this comment how things can be better, I'm just mentioning this here, because someone more experienced than me with cross compiling, will have a good say about this. So let's keep this thread open :).
