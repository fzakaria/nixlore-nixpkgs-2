From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gst_all_1.gst-plugins-rs: init at 0.10.7, mopidy-spotify: re-init at unstable-2023-04-21
Date: Wed, 10 May 2023 22:05:27 +0000
Message-ID: <225143.rc1190434177@nixpkgs.nixlore.dev>
In-Reply-To: <225143.patch.25f705da1208@nixpkgs.nixlore.dev>
References: <225143@nixpkgs.nixlore.dev> <225143.patch.25f705da1208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225143#discussion_r1190434177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
> @@ -0,0 +1,244 @@
> [...]
> +    owner = "gstreamer";
> +    repo = "gst-plugins-rs";
> +    rev = version;
> +    hash = "sha256-AduJe4IcKuO5sfDhdY6o+m+yz8ysT2D/Ny9sODeSPtw=";
> +    # TODO: temporary workaround for case-insensitivity problems with color-name crate - https://github.com/annymosse/color-name/pull/2
> +    nativeBuildInputs = [ yq moreutils ];
> +    postFetch = ''
> +      tomlq --toml-output '.package |= map(if .name == "color-name" then (.source = "git+https://github.com/lilyinstarlight/color-name#cac0ed5b7d2e0682c08c9bfd13089d5494e81b9a" | del(.checksum)) else . end)' $out/Cargo.lock | sponge $out/Cargo.lock

Can we split this line into two or three?
