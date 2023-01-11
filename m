From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aaxtomp3: use resholve not PATH
Date: Wed, 11 Jan 2023 03:14:03 +0000
Message-ID: <209620.rc1066536566@nixpkgs.nixlore.dev>
In-Reply-To: <209620.patch.3cff1da83480@nixpkgs.nixlore.dev>
References: <209620@nixpkgs.nixlore.dev> <209620.patch.3cff1da83480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209620#discussion_r1066536566
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aaxtomp3/default.nix b/pkgs/applications/audio/aaxtomp3/default.nix
> @@ -36,17 +27,51 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  postPatch = ''
> +    substituteInPlace AAXtoMP3 \
> +      --replace 'AAXtoMP3' 'aaxtomp3'
> +    substituteInPlace interactiveAAXtoMP3 \
> +      --replace 'AAXtoMP3' 'aaxtomp3' \
> +      --replace 'call="./aaxtomp3"' 'call="${placeholder "out"}/aaxtomp3"'

```suggestion
      --replace 'call="./aaxtomp3"' 'call="$AAXTOMP3"'
```

Sorry. I misled you before. I wasn't thinking enough steps ahead, and the call behavior is dynamic enough that it's outside of what resholve can ~comfortably handle.

resholve is using a two-phase build to accommodate the occasional shell package that does its own dynamic build-time code generation/adaptation/templating/etc (and then just working on its output). That means the `out` placeholder here is for the inner (unresholved) output.

It's ugly, but instead we can patch a variable into this declaration and then let resholve fix this variable to the right path down below.
