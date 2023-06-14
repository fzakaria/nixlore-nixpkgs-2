From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_error:_could_not_dynamically_open_plugin_file_=E2=80=A6_lib?= =?utf-8?q?nix=5Fdoc=5Fplugin.so?=
Date: Wed, 14 Jun 2023 03:57:23 +0000
Message-ID: <237637.c1590425254@nixpkgs.nixlore.dev>
In-Reply-To: <237637@nixpkgs.nixlore.dev>
References: <237637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237637#issuecomment-1590425254
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a hunch as to why this is happening: most likely you're using a newer version of Nix to build your configuration (the default behaviour of nixos-rebuild is to reexec Nix of the version from the new config but probably *not* with the new nix.conf from the config (bug??)) and so that newer version of Nix is being used with the old nix.conf to build the new NixOS config. 

It's plausible that you can avoid this by either using --fast with nixos-rebuild to disable such reexec or pass `--plugin-files ""` to Nix to fix it temporarily (although you would have to read the nixos-rebuild sources to figure out how). 

I believe that this problem is sadly unavoidable without somehow detecting linker errors and bailing on the dynamic library loading, which, maybe that's possible but I doubt it.
