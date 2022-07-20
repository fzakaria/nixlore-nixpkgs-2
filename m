From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] midi-trigger: init at 0.0.4
Date: Wed, 20 Jul 2022 19:49:51 +0000
Message-ID: <182015.rc925997449@nixpkgs.nixlore.dev>
In-Reply-To: <182015.patch.1afba370b9e3@nixpkgs.nixlore.dev>
References: <182015@nixpkgs.nixlore.dev> <182015.patch.1afba370b9e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182015#discussion_r925997449
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midi-trigger/default.nix b/pkgs/applications/audio/midi-trigger/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "unclechu";
> +    repo = "MIDI-Trigger";
> +    rev = "v${version}";
> +    sha256 = "sha256-tMnN8mTd6Bm46ZIDy0JPSVe77xCZws2XwQLQexDWPgU=";
> +  };
> +
> +  nativeBuildInputs = [ gnumake pkg-config gcc ];

gnumake and gcc should be part of stdenv and don't need to be explicitly included.
