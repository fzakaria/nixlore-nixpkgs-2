From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aaxtomp3: init at 1.3
Date: Sun, 13 Nov 2022 21:23:04 +0000
Message-ID: <200065.rc1020966007@nixpkgs.nixlore.dev>
In-Reply-To: <200065.rc1016516157@nixpkgs.nixlore.dev>
References: <200065@nixpkgs.nixlore.dev> <200065.rc1016516157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200065#discussion_r1020966007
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

makes sense; would you prefer a different name, let variable, or something else?
