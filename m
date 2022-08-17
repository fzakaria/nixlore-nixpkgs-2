From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ryujinx: Add dependencies for the Avalonia UI
Date: Wed, 17 Aug 2022 15:09:54 +0000
Message-ID: <187070.c1218140851@nixpkgs.nixlore.dev>
In-Reply-To: <187070@nixpkgs.nixlore.dev>
References: <187070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187070#issuecomment-1218140851
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! This works fine for me. Because I use sway, I had to run it with `GDK_BACKEND=x11 SDL_VIDEODRIVER=x11`, but that also is the case for the regular frontend.

I think we should wrap the executables with those variables set by default. As far as I know that shouldn't case any regressions on X11.

Same goes for the flag related to SDL2 described in the PR description.

You can use `makeWrappersArgs` to append flags to the wrapper `buildDotnetModule` creates.
