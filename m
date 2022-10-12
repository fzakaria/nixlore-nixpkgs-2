From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parlatype: restore, 2.1 -> 3.1
Date: Wed, 12 Oct 2022 16:40:51 +0000
Message-ID: <195379.rc993688663@nixpkgs.nixlore.dev>
In-Reply-To: <195379.rc991720339@nixpkgs.nixlore.dev>
References: <195379@nixpkgs.nixlore.dev> <195379.rc991720339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195379#discussion_r993688663
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/parlatype/default.nix b/pkgs/applications/audio/parlatype/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    patchShebangs data/meson_post_install.py
> +    patchShebangs libparlatype/tests/data/generate_config_data
> +  '';
> +
> +  doCheck = false;

Because it was like that in the original package :) It seems that the tests require X. Is there a way to run that?

(At least one of them seems to want to interact with the system volume (?) and fails on my machine about half the time, I don't know what that is about.)
