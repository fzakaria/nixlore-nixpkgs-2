From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: fix darwin build, version numbering, and tests
Date: Sun, 24 Jul 2022 07:06:29 +0000
Message-ID: <182647.rc928207802@nixpkgs.nixlore.dev>
In-Reply-To: <182647.rc928199698@nixpkgs.nixlore.dev>
References: <182647@nixpkgs.nixlore.dev> <182647.rc928199698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182647#discussion_r928207802
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/navidrome/default.nix b/pkgs/servers/misc/navidrome/default.nix
> @@ -52,7 +58,9 @@ buildGoModule {
>        --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
>    '';
>  
> -  doCheck = false;
> +  preCheck = ''
> +    export GOFLAGS=''${GOFLAGS//-trimpath/}

> But for tests, there should be no harm in having those references.

Yes, should be fine for tests as we also have `disallowedReferences` for `go`.
