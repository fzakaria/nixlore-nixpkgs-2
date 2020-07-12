From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpm-tools: Specify dependencies and wrap executables
Date: Sun, 12 Jul 2020 14:17:16 +0000
Message-ID: <92966.rc453322113@nixpkgs.nixlore.dev>
In-Reply-To: <92966.patch.ad0ed4e4d028@nixpkgs.nixlore.dev>
References: <92966@nixpkgs.nixlore.dev> <92966.patch.ad0ed4e4d028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92966#discussion_r453322113
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/bpm-tools/default.nix b/pkgs/tools/audio/bpm-tools/default.nix
> @@ -1,8 +1,18 @@
> [...]
> +  flac,
> +  id3v2,
> +  vorbis-tools,
> +  makeWrapper
>  }:
>  
> +let
> +  path = lib.makeBinPath [ gnuplot sox flac id3v2 vorbis-tools ];

We are using both `lib` and `stdenv.lib` (different names for the same thing). Could you choose one and stick with it?
