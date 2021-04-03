From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acousticbrainz-client: init at 0.1
Date: Sat, 03 Apr 2021 00:19:04 +0000
Message-ID: <115780.rc606526721@nixpkgs.nixlore.dev>
In-Reply-To: <115780.rc591807347@nixpkgs.nixlore.dev>
References: <115780@nixpkgs.nixlore.dev> <115780.rc591807347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115780#discussion_r606526721
X-GitHub-Login: SuperSandro2000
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

> I'm not sure, the command removes the whole line where streaming_extractor_music appears.

Right, it cannot do that.
