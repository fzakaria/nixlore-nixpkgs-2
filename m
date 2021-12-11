From: "baconpaul" <baconpaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Surge-XT: unstable-2021-11-07 -> unstable-2021-12-11
Date: Sat, 11 Dec 2021 18:52:22 +0000
Message-ID: <149487.c991747333@nixpkgs.nixlore.dev>
In-Reply-To: <149487@nixpkgs.nixlore.dev>
References: <149487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149487#issuecomment-991747333
X-GitHub-Login: baconpaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Surge Error [Unable to set up User Directory]
> > > Permission denied: '/homeless-shelter/.Surge XT
> > 
> > 
> > `export HOME=$(mktemp -d)`
> > surge should probably not touch $HOME during make install...
> 
> I think this is just the LV2 plugin being started for something, because the binaries print roughly the same now that they're working:
> 
> ```
> SurgeXT Standalone
>   - Version      : 0.99.git-no-branch.git-no-commit with JUCE 60102
>   - Build Info   : 1980-01-01 00:00:00 using GNU-10.3.0
>   - Data         : "/nix/store/y6y0lwmv8wwx4dv4b59c7srrc11374xy-surge-XT-unstable-2021-12-07/share/surge-xt"
>   - User Data    : "/home/bt1cn/Documents/Surge XT"
> ```
> 
> Maybe someone who knows how to use those kinds of audio plugins could check if the plugin works correctly though.
> 
> > > It needs some X-libs added, either via makeWrapper or patchelf
> > 
> > 
> > Sometime explicitly linking them with `NIX_CFLAGS_COMPILE="-lthelib"` also works
> 
> JUCE lists some xlibs [in their code](https://github.com/juce-framework/JUCE/blob/0bac0e78c815d9b6328e238fefc2bb151a5163ec/modules/juce_gui_basics/native/x11/juce_linux_X11_Symbols.h#L601-L614) as `DynamicLibrary`s, I assume this means that it wants to `dlopen` them at runtime. I've fixed the crashing by forcing everything to be dynamically linked against them, I'm not well versed in how JUCE & VST3/LV2 works though.
> 
> The standalone binaries should certainly rely on regular linking for them, the plugins/libraries I'm not so sure about.

One of the problems with LV2 is it needs to run the plugin to build it yeah. And we don't know that we are in the context that we are being probed by the LV2 so we do the normal startup path.

Options are

1. Don't build the LV2, just build the VST3 and Standalone
2. Set the environment variable `XDG_DOCUMENTS_DIR` to a writable directory (any writable directory will work) and surge will use that or
3. Modify the surge code and the LV2 wrapper code to indicate we don't have a home dir some other way

I think 2 is the best choice. Depending on how you do it, could be open to a PR for 3 in the next couple of days as we wrap up the beta. 1 seems kinda not right.
