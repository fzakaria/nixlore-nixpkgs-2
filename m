From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroArchCores: remove, retroarchFull: init, retroarch: use fixed paths on "libretro_info_path"
Date: Sat, 20 Nov 2021 01:07:07 +0000
Message-ID: <146714.c974564565@nixpkgs.nixlore.dev>
In-Reply-To: <146714@nixpkgs.nixlore.dev>
References: <146714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146714#issuecomment-974564565
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure about this. If I run `retroarch` for the first time then `retroarch.cfg` will be created in my `XDG_CONFIG_HOME` directory with the correct values for `libretro_directory` and `libretro_info_path` (because the values will be copied in from `${pkgs.retroarch}/etc/retroarch.cfg`) - but as soon as I do a nixpkgs update + garbage collection then both `libretro_directory` and `libretro_info_path` will be pointing to a path that doesn't exist. I think we **need** a module now.

No because when the path doesn't exist RetroArch will update the config with defaults (that is now up-to-date).

Of course, not ideal, but works :man_shrugging: .

BTW, this is not related to this PR right :thinking: ?
