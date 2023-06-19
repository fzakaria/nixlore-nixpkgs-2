From: "ashsystems" <ashsystems@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minecraft client no longer works on NixOS
Date: Mon, 19 Jun 2023 23:44:37 +0000
Message-ID: <179323.c1597880551@nixpkgs.nixlore.dev>
In-Reply-To: <179323@nixpkgs.nixlore.dev>
References: <179323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179323#issuecomment-1597880551
X-GitHub-Login: ashsystems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nah, I'd rather have simple setup than sticking to the official. Thanks anyways.

This is a good choice, that i could not make, unfortunateally (for accounts of age <18, you cannot use 3rd party launchers)

For anyone who does want to go down this path, here are the steps (because _oh my god did this suck to figure out_).
## Dependencies:
  - `libsecret`: required, not on NixOS by default (*this and flite might not work if installed using `nix-shell`!*)
  - `flite`: might not be required (dependency of narrator)
  - `jdk17`: required, can use `nix-shell`
  - `steam-run`: required, can use `nix-shell`
  - `rustc` (build process only!)

### Installing the Launcher

Download [the official launcher](https://www.minecraft.net/en-us/download) (use the `other linux` button)
- extract the downloaded `.zip`
- now, enter a FHS env bash shell using `steam-run bash` (this emulates the normal linux directories that the launcher expects to be there, like /bin/). at this point **all dependencies** (except `rustc`) must be installed!
- once there, run the `minecraft-launcher` executable, making sure to first set the env var `LD_LIBRARY_PATH` (see below) (may have to `chmod`)

Now, to launch the launcher you can run the following command (**with `steam-run bash`/`steam-run`**)
```bash
LD_LIBRARY_PATH=/home/<your-username>/.nix-profile/lib:/nix/var/nix/profiles/system/sw/lib ~/.minecraft/launcher/minecraft-launcher
```
**You are now done! (*but not if you use fabric (mod loader), or an nvidia optimus laptop...*)**

### Configuring NVIDIA dGPU for optimus laptops (if you dont know what that means, you probably do not have one)

**This is where `rustc` is needed.**

First, copy the following rust code to a file named `java.rs` and compile it with `rustc -C opt-level=3 java.rs` (this will create some build artifacts that can be removed)
```rust
use std::{env, process::Command, os::unix::process::CommandExt};

fn main() {
    Command::new("java")
        .env("__NV_PRIME_RENDER_OFFLOAD", "1")
        .env("__NV_PRIME_RENDER_OFFLOAD_PROVIDER", "NVIDIA-G0")
        .env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
        .env("__VK_LAYER_NV_optimus", "NVIDIA_only")
        .args(env::args().skip(1))
        .exec();
}
```
Then, place the produced executable `java` somewhere :shrug: and edit your minecraft profile in the launcher to use a custom java executable, that being the `java` program that you just created. (this also works with modded version)

### But why rust? isn't bash good?

**WRONG.**

Attempting to use a bash script to replicate the function of the rust program will *not* work. If you do try this, or like me tried it thinking it was the correct way, minecraft *will launch*, and it *will* use the dedicated GPU, however fabric, and any mods for it will not be loaded AT ALL. no error messages, no logs, nothing.

## Notes:

This is not a great way of doing things (having to run multiple commands in the shell every time you want to start the launcher is the big reason, though i might try and improve this in the future), and if anyone wants to upstream a better version of this that would be great

Also, if the current `minecraft-launcher` package is this broken, it seems like a good idea to add some sort of warning to it so that people know not to use it?
