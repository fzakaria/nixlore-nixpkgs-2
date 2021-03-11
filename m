From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acousticbrainz-client: init at 0.1
Date: Thu, 11 Mar 2021 16:28:40 +0000
Message-ID: <115780.rc592510146@nixpkgs.nixlore.dev>
In-Reply-To: <115780.rc591807347@nixpkgs.nixlore.dev>
References: <115780@nixpkgs.nixlore.dev> <115780.rc591807347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115780#discussion_r592510146
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/acousticbrainz-client/default.nix b/pkgs/tools/audio/acousticbrainz-client/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ essentia-extractor python3Packages.requests ];
> +
> +  postPatch = ''
> +    # Avoid installing a copy of the streaming_extractor_music binary,
> +    # which is provided by essentia-extractor
> +    sed -i -e "/streaming_extractor_music/d" setup.py

I took a different approach that does not require patching the script.

https://github.com/NixOS/nixpkgs/blob/d042cc0b234ca62a1588824c42465bbfe97da248/pkgs/tools/audio/acousticbrainz-client/default.nix#L16-L26
