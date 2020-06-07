From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix breaking change in lv2 1.18.0
Date: Sun, 07 Jun 2020 16:07:54 +0000
Message-ID: <89545.rc436378013@nixpkgs.nixlore.dev>
In-Reply-To: <89545.patch.63657a163d72@nixpkgs.nixlore.dev>
References: <89545@nixpkgs.nixlore.dev> <89545.patch.63657a163d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89545#discussion_r436378013
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/drumgizmo/default.nix b/pkgs/applications/audio/drumgizmo/default.nix
> @@ -11,6 +11,9 @@ stdenv.mkDerivation rec {
>      sha256 = "0bpbkzcr3znbwfdk79c14n5k5hh80iqlk2nc03q95vhimbadk8k7";
>    };
>  
> +  # from: http://cgit.drumgizmo.org/plugingizmo.git/commit/?id=be64ddf9da525cd5c6757464efc966052731ba71
> +  patches = [ ./lv2.patch ];

Is it not sufficient to add `http://cgit.drumgizmo.org/plugingizmo.git/patch/?id=be64ddf9da525cd5c6757464efc966052731ba71` to `patches` using `fetchpatch`?
