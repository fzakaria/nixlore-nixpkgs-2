From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aribb25: init at 0.2.7
Date: Fri, 02 Oct 2020 15:24:50 +0000
Message-ID: <96553.rc498890939@nixpkgs.nixlore.dev>
In-Reply-To: <96553.patch.954cf0795c74@nixpkgs.nixlore.dev>
References: <96553@nixpkgs.nixlore.dev> <96553.patch.954cf0795c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96553#discussion_r498890939
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aribb25/default.nix b/pkgs/development/libraries/aribb25/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    sha256 = "1kb9crfqib0npiyjk4zb63zqlzbhqm35nz8nafsvdjd71qbd2amp";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkgconfig ];
> +  buildInputs = if stdenv.isDarwin then [ PCSC ] else [ pcsclite ];
> +
> +  patches = let
> +    url = pr: "https://code.videolan.org/videolan/${pname}/-/merge_requests/${pr}.patch";

This type of patch is unstable, it might change when the MR changes. That would then break the fixed-output-derivation. You should refer to the relevant commits directly instead.
