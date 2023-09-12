From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Tue, 12 Sep 2023 01:29:43 +0000
Message-ID: <225513.c1714831364@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1714831364
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a very minor nit - I think the function of this makeWrapperArgs (which to be fair, should have been apparent to me from the name) would have been more obvious if it was on added on it's own line of makeWrapper args.

I agree that would be more readable, but I don't think it can be done safely because an empty string on its own line confuses the shell's multi-line string handling. Maybe there's a trick to make it work though.

> I'm not sure what the tradeoffs are between prefixing LD_LIBRARY_PATH, or patchelf'ing the final Julia binary with add-opengl-runpath as the implementation. I'm interested to hear what you think.

The approach I've been trying to take is to only add extra "stuff" when some Julia dependency requires it. Hence the current design of `extra-libs.nix` and `extra-python-packages.nix`. I think following in this pattern, we would trigger OpenGL support when relevant dependencies are detected. I was poking through the dependencies of `TempestSDR` and it wasn't immediately clear which one(s) bring in the OpenGL dependency, do you happen to know?

Another consideration is that not every Nix user is on NixOS, so it might not be appropriate to add links to `/run/opengl-driver/` etc. in all cases. I think this would suggest not doing `patchelf` but instead wrapping Julia with a script that conditionally prefixes `LD_LIBRARY_PATH`.
