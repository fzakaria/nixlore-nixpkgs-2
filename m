From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudioFull: pacmd cannot connect to daemon
Date: Sun, 03 Jul 2022 19:11:49 +0000
Message-ID: <177915.c1173155693@nixpkgs.nixlore.dev>
In-Reply-To: <177915@nixpkgs.nixlore.dev>
References: <177915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177915#issuecomment-1173155693
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sorry that my change apparently broke something.

> At this point, I'm not sure how to proceed. Reverting the commit would like fix the issue, but it would break whatever the wrapper tries to accomplish (I'm not sure, as I don't have bluetooth hardware, and the `wrapGAppsHook` isn't my area of expertise).

Wrapping of pulseaudio had been done because the new advanced Bluetooth audio codecs are handled by Gstreamer, not directly by pulseaudio itself. But having a run-time modular architecture, Gstreamer discovers its modules at start time via the `GST_PLUGIN_SYSTEM_PATH_1_0` env variable.

> Several ideas come into my mind:
> 
>     * One could patch pulseaudio so it is more liberal about renamed executables.  However, it is not clear a priori if this would fix `pacmd` or just make the warning go away -- there was probably a reason why pulseaudio doesn't like being renamed.  Also, we would have to decide which executable pulseaudio should call for self execution.

This is worth a try, but I am not familiar enough with the pulseaudio sources to judge how complex such a patch might be.

>     * One could move the wrapper into a wrapper package: pulseaudio builds without wrapping, then a wrapper package (e.g. `buildEnv` with a `postBuild`) could symlink all directories from the original pulseaudio package with the exception of `/bin`.  `postBuild` would add wrappers in `/bin` which just wrap the binaries in the original package without renaming them.  The wrapper package would then be the final pulseaudio package.  This would only work if the `wrapGAppsHook` can be convinced to wrap binaries without renaming them.

I do not fully understand what that is supposed to do, as the pulseaudio daemon process still needs to be invoked through the wrapper and thus with a different path than the wrapped executable.

>     * We don't wrap the pulseaudio binaries at all, but we add all those environment variables directly into the systemd service definition which calls pulseaudio.

This sounds like a promising way, but feels a bit unclean: By not wrapping pulseaudio in the nixpkgs derivation, we let it stay somehow broken – at least for the aspect of Bluetooth enconding, because packages from nixpkgs are not always run in NixOS, but might run in some other distro's environment. Usually we only allow such broken-under-non-NixOS packages only if it is impossible to fix them up during the build process, like when certain permissions need to be set system-wide (wireshark et al.).

And even if we decide to take this path, we need to think about how exactly this `GST_PLUGIN_SYSTEM_PATH_1_0` is passed to the pulseaudio NixOS module. Implementation ideas coming to my mind:

- keep a separate list of Gstreamer packages in the NixOS module: hard to maintain, might deviate from packaging
- expose the list of Gstreamer plugins from the pulseaudio expression (`passthrough`) and read it in the module at Nix evaluation time
- build the plugin path in the pulseaudio expression at Nix build time and expose it to the module (`passthrough`)
- write the env var to a file at pulseaudio build time and read it from the systemd service at startup

Another approach I can think of is trying to patch the GST plugin path directly into the source code at build time instead of doing the discovery at run time. But as I am not familiar with the Gstreamer sources, I cannot say how hard or complex this is likely to turn out.
