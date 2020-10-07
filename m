From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Wed, 07 Oct 2020 12:03:04 +0000
Message-ID: <93450.rc500955571@nixpkgs.nixlore.dev>
In-Reply-To: <93450.patch.3248506a002a@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.patch.3248506a002a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r500955571
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -108,46 +171,25 @@ let
> [...]
> -          <first-resource>yes</first-resource>
> -          <accept-ogg-theora>yes</accept-ogg-theora>
> -          <agent command="vlc" arguments="-I dummy %in --sout #transcode{venc=ffmpeg,vcodec=mp2v,vb=4096,fps=25,aenc=ffmpeg,acodec=mpga,ab=192,samplerate=44100,channels=2}:standard{access=file,mux=ps,dst=%out} vlc:quit"/>
> -          <buffer size="14400000" chunk-size="512000" fill-size="120000"/>
> -        </profile>
> -      </profiles>
> -    </transcoding>
> +${transcodingConfig}

Indentation (keep in mind it is ["intelligently stripped"](https://nixos.org/manual/nix/stable/#idm140737322059168) from multiline strings).
