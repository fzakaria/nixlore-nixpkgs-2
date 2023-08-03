From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] .NET Global Tools
Date: Thu, 03 Aug 2023 14:18:03 +0000
Message-ID: <235041.c1664072919@nixpkgs.nixlore.dev>
In-Reply-To: <235041@nixpkgs.nixlore.dev>
References: <235041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235041#issuecomment-1664072919
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that the `useDotnetFromEnv` can't correctly decide which is the actual dotnet directory.

I think assuming that `$(dirname "$(dirname "$(which dotnet)")")` will lead to the actual dotnet directory not correct.

If I install dotnet using `environment.packages` the binary will get symlinked to `/run/current-system/sw/bin/dotnet`, thus the earlier expression will evaluate to `/run/current-system/sw`

If I use home-manager, it will be linked to `/etc/profiles/per-user/<uname>/bin/dotnet`, leading to `/etc/profiles/per-user/<uname>` as the result.

Because of this, I can't run `omnisharp-roslyn` (or any other of these "global tool" packages) because of the invalid `DOTNET_ROOT` env-var.

I'm not sure how this could be fixed, as following symlinks is way too inconsistent.

I don't know if this is only an issue for me.
If anyone could please check that it even runs for them (while having dotnet installed, as to not trigger the fallback), that would be great.
