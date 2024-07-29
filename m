From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv: binaries with capabilities cannot make use of them
Date: Mon, 29 Jul 2024 11:39:52 +0000
Message-ID: <217119.c2255705020@nixpkgs.nixlore.dev>
In-Reply-To: <217119@nixpkgs.nixlore.dev>
References: <217119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217119#issuecomment-2255705020
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was hoping flatpak had already implemented a solution [to executing arbitrary code on the host system with user privileges]

It has, `flatpak-session-helper`, as described in <https://github.com/NixOS/nixpkgs/issues/217119#issuecomment-2004146107>. The client for this is the equivalent of `flatpak-spawn --host`.

Obviously this is a massive sandbox hole, therefore it is not allowed for most Flatpak apps. Some especially privileged apps (mostly IDEs) do require this access, and should not be installed unless you completely trust them. Similarly, it is possible to give any Flatpak app this access, but that defeats the sandbox, so this should only be done for apps that you completely trust with access to your user account.

Steam's pressure-vessel is not designed to be a security boundary, so it technically has access to this mechanism (when not running in a Flatpak app). `steam-runtime-launch-client --host` is an alternative to `flatpak-spawn --host` which is available inside the Steam Runtime environment.

As I said in https://github.com/NixOS/nixpkgs/issues/217119#issuecomment-2004146107, at the moment SteamVR's scripts use `steam-runtime-launch-client --alongside-steam` to launch commands that cannot work as designed inside the Steam Linux Runtime container for various technical reasons. On typical Linux distributions like Arch, Fedora and Ubuntu that ends up having the user's full privileges, but in NixOS that command ends up running inside the "FHS env", therefore its access to the host system is constrained and in particular it cannot elevate its capabilities by any means (setuid or otherwise).

As I said in https://github.com/NixOS/nixpkgs/issues/217119#issuecomment-2004146107, in principle, someone from NixOS could try hacking SteamVR's scripts so that it uses `steam-runtime-launch-client --host --alongside-steam` (which means "first try `--host`, then fall back to `--alongside-steam`") in `bin/vrsetup.sh`, or so that it somehow (?) detects that it is already running inside a NixOS "FHS env" and in that situation switches to using `--host` instead of `--alongside-steam`.

The intersection between the minority of gamers who use VR and the minority of gamers who run NixOS is probably quite small, so I hope you can understand why this is unlikely to be a high priority for anyone within Valve! As a result, it's unlikely that this will change unless someone from NixOS can suggest a tested change that is not too intrusive.
