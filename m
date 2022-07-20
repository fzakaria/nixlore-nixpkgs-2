From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] midi-trigger: init at 0.0.4
Date: Wed, 20 Jul 2022 21:00:01 +0000
Message-ID: <182015.rc926050024@nixpkgs.nixlore.dev>
In-Reply-To: <182015.rc925997449@nixpkgs.nixlore.dev>
References: <182015@nixpkgs.nixlore.dev> <182015.rc925997449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182015#discussion_r926050024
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

Also, if you're going to cut a new release, maybe add an `install` target to the makefile? Or just use an existing build system like Meson or CMake.
