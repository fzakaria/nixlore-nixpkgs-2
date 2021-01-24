From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tts: unstable-2020-06-17 -> 0.0.9
Date: Sun, 24 Jan 2021 13:21:00 +0000
Message-ID: <110690.rc563291874@nixpkgs.nixlore.dev>
In-Reply-To: <110690.patch.5fc4e480f2bf@nixpkgs.nixlore.dev>
References: <110690@nixpkgs.nixlore.dev> <110690.patch.5fc4e480f2bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110690#discussion_r563291874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/tts/default.nix b/pkgs/tools/audio/tts/default.nix
> @@ -88,17 +83,23 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
>    postInstall = ''
>      cp -r TTS/server/templates/ $out/${python3.sitePackages}/TTS/server
> +    # cython modules are not installed for some reasons
> +    (
> +      cd TTS/tts/layers/glow_tts/monotonic_align
> +      ${python3Packages.python.interpreter} setup.py install --prefix=$out
> +    )

I am not sure if the subshell could break things. Does it forward everything correctly?
