From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airwindows: init at unstable-2020-08-24
Date: Thu, 28 May 2020 08:49:47 +0000
Message-ID: <89084.rc431680509@nixpkgs.nixlore.dev>
In-Reply-To: <89084.patch.e277c523d147@nixpkgs.nixlore.dev>
References: <89084@nixpkgs.nixlore.dev> <89084.patch.e277c523d147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89084#discussion_r431680509
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/airwindows/default.nix b/pkgs/applications/audio/airwindows/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "airwindows";
> +    repo = "airwindows";
> +    rev = "897c0830e603a950e838a3753f89334bdf56bb71";
> +    sha256 = "1mh7c176fdl5y5ixkgzj2j2b7qifp3lgnxmbn6b7bvg3sv5wsxg3";
> +  };
> +
> +  vst-sdk = stdenv.mkDerivation rec {

I see this duplicated over in the already existing `airwave` distribution, just in a different version.

https://github.com/NixOS/nixpkgs/blob/84cf00f98031e93f389f1eb93c4a7374a33cc0a9/pkgs/applications/audio/airwave/default.nix#L16-L26
And a PR with the SDK part updated to the very version you're requiring here, #82380

I think I'd rather see this as a separate derivation, but there were objections to that a long while ago (#10006). I wonder if these still exist? Just commenting on this situation, not requesting any change in particular.
