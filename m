From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 28.0.3 (additional to 27.x)
Date: Thu, 06 Oct 2022 17:03:40 +0000
Message-ID: <194578.c1270416847@nixpkgs.nixlore.dev>
In-Reply-To: <194578@nixpkgs.nixlore.dev>
References: <194578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194578#issuecomment-1270416847
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

obs doesn't pick up its built-in plugins, setting OBS_PLUGINS_PATH to ./result/lib/obs-plugins (same with OBS_PLUGINS_DATA_PATH and share) makes startup succeed. Trying to figure out how to properly fix that.

Also we should consider building it with [Qt 6](https://github.com/obsproject/obs-studio/discussions/6481), which may cause plugin incompatibilities however.

Edit v2: Found it:

1. [obs-nix.c](https://github.com/obsproject/obs-studio/blob/master/libobs/obs-nix.c#L57) (referring to unix, not us) sets the default plugin path to `OBS_INSTALL_PREFIX "/" OBS_PLUGIN_DESTINATION`.
2. OBS_INSTALL_PREFIX is [`$out`](https://github.com/obsproject/obs-studio/blob/8db359d060881221771b15967e9638dafb1b7809/cmake/Modules/ObsDefaults_Linux.cmake#L76) (so an absolute store path)
3. OBS_PLUGINS_DATA_PATH is [`${OBS_LIBRARY_DESTINATION}/obs-plugins`](https://github.com/obsproject/obs-studio/blob/ef2b0a0f52302e3c22b64feccfdbe096043ba1c5/cmake/external/ObsPluginHelpers.cmake#L526)
4. OBS_LIBRARY_DESTINATION is [`CMAKE_INSTALL_LIBDIR`](https://github.com/obsproject/obs-studio/blob/8db359d060881221771b15967e9638dafb1b7809/cmake/Modules/ObsDefaults_Linux.cmake#L69)
5. CMAKE_INSTALL_LIBDIR is [`$out/lib`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L101), so again an absolute store path
6. Therefore, the builtin plugin path is "/nix/store/bla/" + "/" + "/nix/store/bla/lib", which is wrong

The issue is that obs assumes that CMAKE_INSTALL_LIBDIR is a relative directory (usually, just `lib`). Compare with [Alpine Linux](https://git.alpinelinux.org/aports/tree/community/obs-studio/APKBUILD#n68).

Thinking of a solution
