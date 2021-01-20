From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Wed, 20 Jan 2021 22:01:03 +0000
Message-ID: <108562.rc561335805@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc561296634@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc561296634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r561335805
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/general/default.nix b/pkgs/development/octave-modules/general/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
> +    sha256 = "0jmvczssqz1aa665v9h8k9cchb7mg3n9af6b5kh9b2qcjl4r9l7v";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    nettle

In that case, what should be in `nativeBuildInputs` rather than `buildInputs`? I'm not quite sure where certain tools are supposed to go. I know that the main difference comes down to cross-compilation, but am unsure beyond that. (This goes for all the other comments (below) regarding this particular issue.
