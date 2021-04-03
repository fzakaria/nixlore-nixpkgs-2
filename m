From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acousticbrainz-client: init at 0.1
Date: Sat, 03 Apr 2021 00:19:39 +0000
Message-ID: <115780.rc606527008@nixpkgs.nixlore.dev>
In-Reply-To: <115780.patch.2f99b3e0f65f@nixpkgs.nixlore.dev>
References: <115780@nixpkgs.nixlore.dev> <115780.patch.2f99b3e0f65f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115780#discussion_r606527008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/acousticbrainz-client/default.nix b/pkgs/tools/audio/acousticbrainz-client/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    # The installer needs the streaming_extractor_music binary in the source directoy,
> +    # so we provide a symlink to it.
> +    ln -s ${essentia-extractor}/bin/streaming_extractor_music streaming_extractor_music
> +  '';
> +
> +  postInstall = ''
> +    # The installer includes a copy of the streaming_extractor_music binary (not a symlink),
> +    # which we don't need, because the wrapper adds ${essentia-extractor}/binary to PATH.

```suggestion
    # which we don't need, because the wrapper adds essentia-extractor/binary to PATH.
```
