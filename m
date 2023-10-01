From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immich: init at 1.79.1
Date: Sun, 01 Oct 2023 01:29:03 +0000
Message-ID: <244803.c1741915853@nixpkgs.nixlore.dev>
In-Reply-To: <244803@nixpkgs.nixlore.dev>
References: <244803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244803#issuecomment-1741915853
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!WARNING]
> I've tried updating this to v1.79.1, but ran into issues with the server's updated sharp dependency, which now tries to download stuff at install time which is prohibited by the sandbox. Since this is done in the dependency download step in `buildNpmPackage`, there is no easy workaround at this time. (Or at least none that I am aware of).
>
> I'll have to revisit this later. If you know a workaround, please let me know.
>
> ```
> npm ERR! code 1
> npm ERR! path /build/server/node_modules/sharp
> npm ERR! command failed
> npm ERR! command sh -c (node install/libvips && node install/dll-copy && prebuild-install) || (node install/can-compile && node-gyp rebuild && node install/dll-copy)
> npm ERR! sharp: Downloading https://github.com/lovell/sharp-libvips/releases/download/v8.14.5/libvips-8.14.5-linux-x64.tar.br
> npm ERR! sharp: Please see https://sharp.pixelplumbing.com/install for required dependencies
> npm ERR! sharp: Installation error: getaddrinfo EAI_AGAIN github.com
> 
> npm ERR! A complete log of this run can be found in: /build/cache/_logs/2023-10-01T00_51_29_351Z-debug-0.log

- The protobuf issues seem to have been solved automatically, as I initially expected
- Rebased on nixpkgs/master and updated to immich v1.79.1
- Added packages for new required dependencies `clip-server` and `open-clip-torch`
- All packages except the server are building, but beware that the nixos tests could not run yet.

If you want to test this PR right now, please refer to the [previous version](https://github.com/NixOS/nixpkgs/commit/ce90a106a1aa939a2bc73ce12cbeb35ead0cc87e).
