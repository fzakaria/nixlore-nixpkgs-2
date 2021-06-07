From: "ribose-jeffreylau" <ribose-jeffreylau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rnp: init at 0.15.1
Date: Mon, 07 Jun 2021 05:34:41 +0000
Message-ID: <118744.rc646282238@nixpkgs.nixlore.dev>
In-Reply-To: <118744.rc646047090@nixpkgs.nixlore.dev>
References: <118744@nixpkgs.nixlore.dev> <118744.rc646047090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118744#discussion_r646282238
X-GitHub-Login: ribose-jeffreylau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rnp/default.nix b/pkgs/tools/security/rnp/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rnpgp";
> +    repo = "rnp";
> +    rev = "v${version}";
> +    sha256 = "1l7y99rcss5w24lil6nqwr0dzh2jvq0qxmdvq7j5yx3fdssd5xsv";
> +  };
> +
> +  buildInputs = [ zlib bzip2 json_c botan2 gtest python3 gnupg ];

Thanks for the suggestion.  I tried moving `gtest` to `checkInputs` but `buildPhase` would fail.  Since it is a build-time dependency, I've decided to move it to `nativeBuildInputs` instead.
