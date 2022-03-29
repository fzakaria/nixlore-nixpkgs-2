From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: waypipe package doesn't seem to import enough drivers
Date: Tue, 29 Mar 2022 20:02:23 +0000
Message-ID: <166177.c1082321056@nixpkgs.nixlore.dev>
In-Reply-To: <166177@nixpkgs.nixlore.dev>
References: <166177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166177#issuecomment-1082321056
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, in this case because it isn't NixOS (`KDE neon`). Unfortunately such OpenGL apps don't work out-of-the box on non-NixOS systems due to those hard-coded paths (`/run/opengl-driver`). It should be possible to override the path via `$LIBGL_DRIVERS_PATH` (https://docs.mesa3d.org/envvars.html) or `$LD_LIBRARY_PATH`. See https://github.com/NixOS/nixpkgs/issues/62169 and https://github.com/NixOS/nixpkgs/issues/9415 for more information (not sure if there's a guide in the wiki or blog posts). I'll go ahead and close this issue in favor of those issues then if you don't mind. Hopefully we'll have a better solution for this in the future.
