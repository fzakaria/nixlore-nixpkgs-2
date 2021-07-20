From: "Ashe" <Ashe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS + Steam discussion thread
Date: Tue, 20 Jul 2021 17:16:23 +0000
Message-ID: <108598.c883559542@nixpkgs.nixlore.dev>
In-Reply-To: <108598@nixpkgs.nixlore.dev>
References: <108598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108598#issuecomment-883559542
X-GitHub-Login: Ashe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Ashe just to make sure it's not a similar issue to #126428/#126435, could you try and see if the issues persist with this in your config?
> 
> (if you have steam installed through your home-manager config or something, just put the override there).
> What this config does is set `VK_ICD_FILENAMES` to the amd-specific ICD files.
> I think that your issues may be caused by DXVK not being able to find the proper ICD files, and thus DX11 games error out, especially if the fallback lavapipe implementation is selected, as this is slow even if games manage to run on it.
> note that #126435 should fix this, so if the above config works, I'd appreciate you testing if that PR also works, if possible.

Unfortunately, that didn't fix anything. Honestly it's hard to conduct tests since there's so many variables. 
* Deep Rock Galactic didn't complain about DirectX10 stuff like before, but now freezes with a black screen depending on the proton version I use
* Other games which previously complained about DirectX just quit straight away. This might be a good sign, since this was the functionality I had when I tried flatpak with steam, so maybe the DirectX error was fixed, but there's an even bigger issue.

Looking at the main post in #130699 I too have some similar logging with regards to `pressure-vessel-adverb: No such file or directory`:

```
pressure-vessel-wrap[31951]: W: "/nix/store/wvgyhnd3rn6dhxzbr5r71gx2q9mhgshj-glibc-2.32-48/lib/ld-2.32.so" is unlikely to appear
in "/run/host"
pressure-vessel-wrap[31951]: W: "/nix/store/wvgyhnd3rn6dhxzbr5r71gx2q9mhgshj-glibc-2.32-48/lib/ld-2.32.so" is unlikely to appear
in "/run/host"
pressure-vessel-wrap[31951]: W: "/nix/store/d2lr6zj99qymk1c8qci433yjx1ggx5l4-glibc-2.32-48/lib/ld-2.32.so" is unlikely to appear
in "/run/host"
pressure-vessel-wrap[31951]: W: "/nix/store/d2lr6zj99qymk1c8qci433yjx1ggx5l4-glibc-2.32-48/lib/ld-2.32.so" is unlikely to appear
in "/run/host"
pressure-vessel-wrap[31951]: W: Found more than one possible libdrm data directory from provider
pressure-vessel-wrap[31951]: W: "/nix/store/d6i9rx79d0qzrz2cqwwc5sj78wwr919n-libdrm-2.4.106/share/libdrm" is unlikely to appear in "/run/host"
bwrap: execvp /usr/lib/pressure-vessel/from-host/bin/pressure-vessel-adverb: No such file or directory
Game removed: AppID 548430 "", ProcID 31950
Uploaded AppInterfaceStats to Steam
Exiting app 548430
```

If this comment is a separate thing then I'll exit this discussion but overall it seems like steam is rampant with bugs at the moment, I hope we can figure all these things out!
