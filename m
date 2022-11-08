From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aaxtomp3: init at 1.3
Date: Tue, 08 Nov 2022 12:13:36 +0000
Message-ID: <200065.rc1016546930@nixpkgs.nixlore.dev>
In-Reply-To: <200065.rc1016516157@nixpkgs.nixlore.dev>
References: <200065@nixpkgs.nixlore.dev> <200065.rc1016516157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200065#discussion_r1016546930
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aaxtomp3/default.nix b/pkgs/applications/audio/aaxtomp3/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    lame
> +    mediainfo
> +    mp4v2
> +  ];
> +
> +  installPhase = ''
> +    install -Dm755 AAXtoMP3 $out/bin/aaxtomp3
> +    wrapProgram $out/bin/aaxtomp3 --prefix PATH : ${lib.makeBinPath runtimeInputs}

the author does not describe any "optional dependencies", [see upstream](https://github.com/KrumpetPirate/AAXtoMP3#requirements). as well, all of these binaries are called within the `aaxtomp3` script, as confirmed via manual review.
