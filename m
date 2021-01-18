From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 18 Jan 2021 02:40:12 +0000
Message-ID: <100655.c761942257@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-761942257
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can't use a `ld.so.cache` from one environment (like the soldier runtime) and expect it to list libraries from a different environment (like yours).

Yes, I ended up discovering that, and creating an ld.so.cache in the sysroot was much easier then I though, and worked much better than relying on one for another system. I only did that because I thought the cache listed _directories to search in_, instead of _how to match soname to library_, and that assumption was wrong.

> If capsule-capture-libs is told to look in a sysroot (like `$PRESSURE_VESSEL_GRAPHICS_PROVIDER`) then it should already be looking for `/etc/ld.so.cache` relative to that sysroot.

Yes, and that's what comment on removing the need for libcapsule modification alluded to: the behavior we need is already what it does, assuming an ld.so.cache is present and properly setup. I created such a cache, and that removed the need for most of what I did, which is great.

> if you're running Steam and its child processes like `steamwebhelper` in a filesystem namespace via a bwrap container, and pressure-vessel-wrap is another child process of Steam, then surely pressure-vessel-wrap starts in the same filesystem namespace as Steam; therefore if Steam can see `/lib64/ld-linux-x86-64.so.2` (possibly a symlink) in its view of the filesystem, then pressure-vessel-wrap is running in the same view of the filesystem, and so will be run by that same ELF interpreter, without needing to be wrapped specially?

I would think so too, but I'm not super familiar the way we wrap the Steam client, none of what I did required me to understand it, so maybe there's something we're not wrapping? Anyway, what made me add the explicit linker calls was that pretty much every executable it ran returned a cryptic execve error. Something like:

```sh
bwrap: execve (program): No such file or directory
```

Edit: don't know if it's relevant, but I think it was actually execvp, not execve.

However, this was very early on, maybe something else I did also happened to fix it. It's quite late now where I live, but tomorrow I'll try and remove the linker to see if it still works. Maybe I could try doing something in the Steam expression, too, so that it propagates its linker? Or maybe it already does, and there's another unrelated problem? This was indeed very confusing.

> If you are running pressure-vessel "by hand" for testing, that's fine, but you will need to be running it in the same environment in which you plan to run Steam when the whole joined-up system is in place.

Yes, this is critical. In my debugging case, the way to do that was ensure the version of nixpkgs from which the sysroot was built is the same as the version my system is running. The premise of nix is that if the inputs are the same, so should the outputs be. Though I believe this wouldn't be a problem when the finished solutions rolls out, as I don't think anyone would like to build their system with one version and override it exclusively for steam.
