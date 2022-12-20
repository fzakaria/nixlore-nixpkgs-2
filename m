From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: GameScope
Date: Tue, 20 Dec 2022 14:39:18 +0000
Message-ID: <162562.c1359467957@nixpkgs.nixlore.dev>
In-Reply-To: <162562@nixpkgs.nixlore.dev>
References: <162562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162562#issuecomment-1359467957
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gamescope does work in Flatpak Steam, I did some digging and [what Flatpak is doing](https://github.com/flatpak/flatpak/blob/60e2cceb8cc12d84bfd0b98e83bc22a4507a4089/common/flatpak-run.c#L337-L345) is _mostly_ equivalent to passing
```
  extraBwrapArgs = [
    "--tmpfs /tmp/.X11-unix"
    "--ro-bind /tmp/.X11-unix/X0 /tmp/.X11-unix/X0"
  ];
```
in `steam-fhsenv`'s call to `buildFHSUserEnv`, [but with some code to parse `$DISPLAY`](https://github.com/flatpak/flatpak/blob/60e2cceb8cc12d84bfd0b98e83bc22a4507a4089/common/flatpak-run.c#L229-L274) for the appropriate socket name instead of just assuming `X0`, and some sanity checks on ensuring it actually exists to begin with. I don't think it's currently possible to replicate that code in nixpkgs; I *think* we'd need the ability to prepend some additional bash to `buildFHSUserEnv`'s `bwrapCmd`.
