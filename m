From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] shuriken: init at 0.5.2
Date: Sat, 18 Feb 2023 09:25:18 +0000
Message-ID: <216837.rc1110944812@nixpkgs.nixlore.dev>
In-Reply-To: <216837.patch.0a73200ef70e@nixpkgs.nixlore.dev>
References: <216837@nixpkgs.nixlore.dev> <216837.patch.0a73200ef70e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216837#discussion_r1110944812
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/shuriken/default.nix b/pkgs/applications/audio/shuriken/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    echo yes | bash build
> +    INSTALL_ROOT=$out make install
> +    )
> +  '';
> +
> +  meta = with lib;
> +    {
> +      description = "Shuriken is an open source beat slicer which harnesses the power of aubio's onset detection algorithms and Rubber Band's time stretching capabilities. A simple Qt interface makes it easy to slice up drum loops, assign individual drum hits to MIDI keys, and change the tempo of loops in real-time. The JUCE library takes care of handling audio and MIDI behind the scenes.";

You can use `description` for a short summary of the app. This line can be used in `longDescription`

```suggestion
      longDescription = ''
        Shuriken is an open source beat slicer which harnesses the power of aubio's onset detection algorithms and Rubber Band's time stretching capabilities. A simple Qt interface makes it easy to slice up drum loops, assign individual drum hits to MIDI keys, and change the tempo of loops in real-time. The JUCE library takes care of handling audio and MIDI behind the scenes.
       '';
```
