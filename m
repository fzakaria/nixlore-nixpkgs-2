From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] beets: major refactoring
Date: Mon, 09 May 2022 09:55:15 +0000
Message-ID: <172032.rc867839622@nixpkgs.nixlore.dev>
In-Reply-To: <172032.rc867551644@nixpkgs.nixlore.dev>
References: <172032@nixpkgs.nixlore.dev> <172032.rc867551644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172032#discussion_r867839622
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/builtin-plugins.nix b/pkgs/tools/audio/beets/builtin-plugins.nix
> @@ -0,0 +1,94 @@
> [...]
> +, aacgain ? null
> +, essentia-extractor ? null
> +, ffmpeg ? null
> +, flac ? null
> +, imagemagick ? null
> +, keyfinder-cli ? null
> +, mp3gain ? null
> +, mp3val ? null

``? null`` are actually a big trap and often hide bugs when packages get renamed or removed and something is forgotten. If people want to disable a dependency there is either a flag like ``flacSupport ? true`` or ``withFlac ? true`` or you are on your own. Especially with python dependency are more often then not a hard requirement and simply removing some of them just causes a fail to build.
