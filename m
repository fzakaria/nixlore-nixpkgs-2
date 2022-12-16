From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: OpenAL fails to initialize, no audio in-game
Date: Fri, 16 Dec 2022 10:29:47 +0000
Message-ID: <206378.c1354523308@nixpkgs.nixlore.dev>
In-Reply-To: <206378@nixpkgs.nixlore.dev>
References: <206378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206378#issuecomment-1354523308
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Obviously there are a handful of "stateful" `alsoft.conf` includes here, but it seems to me they're unrelated to the issue and the core issue is 

```console
[ALSOFT] (WW) Failed to load libpulse.so.0
[ALSOFT] (WW) Failed to initialize backend "pulse"
[ALSOFT] (WW) No playback backend available!
[ALSOFT] (WW) No capture backend available!
```

which shouldn't be affected by these configs and instead has to do with OpenAL being unable to discover the libpulse.so.0 provided by the context minecraft is launching within.

It seems that it should be provided by the `wrapQtApp` invocation setting `LD_LIBRARY_PATH`, but for some reason it's not being discovered?

**EDIT:** Checking, `/nix/store/74ah8v4146vcp273vj3p53np81mk4fvg-libpulseaudio-16.1/lib` *is* in fact added to `LD_LIBRARY_PATH` in the wrapper, and `/nix/store/74ah8v4146vcp273vj3p53np81mk4fvg-libpulseaudio-16.1/lib` does contain `libpulse.so.0` so I'm mystified by this.
