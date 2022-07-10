From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudioFull: pacmd cannot connect to daemon
Date: Sun, 10 Jul 2022 11:46:47 +0000
Message-ID: <177915.c1179712701@nixpkgs.nixlore.dev>
In-Reply-To: <177915@nixpkgs.nixlore.dev>
References: <177915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177915#issuecomment-1179712701
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dear @schmittlauch , thanks for your opinions.

After thinking about the alternatives again, my gut feeling tells me that changing the wrapper mechanism is the best solution.  Changes to the pulseaudio source code are quite fragile, need deep knowledge, and are prone to breakage with version updates.  Also, I totally agree with your stance on keeping pulseaudio usable on non-NixOS systems.

> > * One could move the wrapper into a wrapper package: pulseaudio builds without wrapping, then a wrapper package (e.g. `buildEnv` with a `postBuild`) could symlink all directories from the original pulseaudio package with the exception of `/bin`.  `postBuild` would add wrappers in `/bin` which just wrap the binaries in the original package without renaming them.  The wrapper package would then be the final pulseaudio package.  This would only work if the `wrapGAppsHook` can be convinced to wrap binaries without renaming them.
> 
> I do not fully understand what that is supposed to do, as the pulseaudio daemon process still needs to be invoked through the wrapper and thus with a different path than the wrapped executable.

The current implementation installs the binary `${pulseaudio}/bin/pulseaudio`, then moves this binary to `${pulseaudio}/bin/.pulseaudio-unwrapped`, which pulseaudio complains about.  With `buildEnv`, we would have an "inner" package `pulseaudio-unwrapped`, and the installation procedure would install the pulseaudio binary in `${pulseaudio-unwrapped}/bin/pulseaudio`.  Then, in the final `pulseaudio` package (which would merely be a `buildEnv`), one would first create a symlink `${pulseaudio}/bin/pulseaudio -> ${pulseaudio-unwrapped}/bin/pulseaudio`.  Then `wrapGApp` finds this symlink and treats it as just another binary to be wrapped: It renames the symlink, so it reads `${pulseaudio}/bin/.pulseaudio-unwrapped -> ${pulseaudio-unwrapped}/bin/pulseaudio`, then creates a wrapper `${pulseaudio}/bin/pulseaudio`.  Hence, the original binary `${pulseaudio-unwrapped}/bin/pulseaudio` is not modified/renamed/removed.

While trying to implement this idea, I realized that this can even be accomplished without a `buildEnv` wrapper package: We can instruct the pulseaudio installation mechanism to put the binaries in a different location (e.g. `${pulseaudio}/.bin-unwrapped/` directory), then create symlinks like `${pulseaudio}/bin/pulseaudio -> ${pulseaudio}/.bin-unwrapped/pulseaudio` before `wrapGApp` finds those symlinks and does its wrapping without touching anything in `${pulseaudio}/.bin-unwrapped/`.  Using a `.bin-unwrapped/` directory feels strange, but a superficial test shows it fixes the issue and didn't show any new issues.  As touching `pulseaudio` forces a mass rebuild (through the `libpulseaudio` package attribute), I couldn't test any further.

I put my implementation attempt here https://github.com/NixOS/nixpkgs/pull/180976 .  @schmittlauch , maybe you can have a look or -- depending on your hardware -- even do a more complete test.
