From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tts: 0.0.15.1 -> 0.1.2
Date: Sat, 10 Jul 2021 12:46:34 +0000
Message-ID: <129170.rc667335281@nixpkgs.nixlore.dev>
In-Reply-To: <129170.rc667314977@nixpkgs.nixlore.dev>
References: <129170@nixpkgs.nixlore.dev> <129170.rc667314977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129170#discussion_r667335281
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/tts/default.nix b/pkgs/tools/audio/tts/default.nix
> @@ -12,25 +12,24 @@
> [...]
> -#   https://github.com/coqui-ai/TTS/releases/tag/v0.0.15.1
> +#   https://github.com/coqui-ai/TTS/releases/tag/v0.1.2
>  #
>  # For now, for deployment check the systemd unit in the pull request:
>  #   https://github.com/NixOS/nixpkgs/pull/103851#issue-521121136
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "tts";

On my desktop the build including tests completes in rougly 8 minutes, which I personally think is bearable, to make sure we didn't miss anything.



Maybe it is time to create a module and disable the tests for endusers, just like we did for home assistant? Ultimately if the package isn't cached it is usually due to a tensorflow or pytorch issue, so I hardly think the tts build time matters alot.
