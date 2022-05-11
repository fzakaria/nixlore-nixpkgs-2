From: "theklaaa" <theklaaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk: input methods stop working for gtk apps after version 3.24.32 under wayland (sway)
Date: Wed, 11 May 2022 13:26:45 +0000
Message-ID: <172406.c1123761422@nixpkgs.nixlore.dev>
In-Reply-To: <172406@nixpkgs.nixlore.dev>
References: <172406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172406#issuecomment-1123761422
X-GitHub-Login: theklaaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, so, there already is a script touching this exact file in [pkgs/development/libraries/gtk/hooks/clean-immodules-cache.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/gtk/hooks/clean-immodules-cache.sh), and my initial attempt at fixing this was actually doing it in there. (Or, ideally, adding a second hook like that.) However, that led to weird problems where this somehow affected the build for libpeas, and I'm also a bit confused as to why the script runs as a setup hook only to add a function to fixupOutputHooks. If you agree with the approach in principle, I think now might be the time for me to actually find out what's going on there '^^
