From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv: binaries with capabilities cannot make use of them
Date: Sun, 17 Mar 2024 18:05:29 +0000
Message-ID: <217119.c2002558989@nixpkgs.nixlore.dev>
In-Reply-To: <217119@nixpkgs.nixlore.dev>
References: <217119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217119#issuecomment-2002558989
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news first: I've made some progress on this.

To get access to certain (or all) caps, you can simply put the `--cap-add $CAP` bwrap arg into steam's extraBwrapArgs.

For easily testing whether caps work, we can use `capsh`:

```
cp `which capsh` .
sudo setcap ./capsh
steam-run ./capsh --print
```

If the cap is there, it'll print:

```
Current: cap_wake_alarm=i cap_sys_nice+ep
```

When I uncomment the SLR check in vrstartup.sh, I can get SteamVR to start in `steam-run` without the error message:

```
vrcompositor-launcher.sh[662777]: exec /Volumes/Games/SteamVR/bin/linux64/vrcompositor-launcher
Using vrcompositor capability proxy
Launching /Volumes/Games/SteamVR/bin/linux64/vrcompositor
```

Hooray!

Bad news: This breaks steam.

On startup, you get the generic "your system does not support userns" popup and this error message in the log:

```
bwrap: Unexpected capabilities but not setuid, old file caps config?
```

Soooo how exactly are we supposed to add caps to the env if pressure-vessel errors out when it gets any access to caps?
  
Pinging @smcv because you might know how this is intended to work.
