From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix proton versions with pressure-vessel
Date: Mon, 01 Mar 2021 19:19:11 +0000
Message-ID: <114024.c788202673@nixpkgs.nixlore.dev>
In-Reply-To: <114024@nixpkgs.nixlore.dev>
References: <114024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114024#issuecomment-788202673
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@starcraft66, I've analysed your config and nothing jumps out as a potential cause. The only thing a bit strange is that on `nixpkgs-unstable`, the last two commits aren't applied, but they were just documentation anyway. I'd suggest using `master` instead of `nixpkgs-unstable` in the future, though.

To try and find the problem, we need more info. First, I will shortly create a branch with `vulkan-loader`, maybe we luck out and that's what's missing (I don't think that's the case, but trying won't hurt). In the more likely case there's something else, I ask that you run:
```sh
# ~/steam.log may be modified to /tmp/steam.log if you prefer
PRESSURE_VESSEL_VERBOSE=1 CAPSULE_DEBUG=all steam 2>&1 | tee ~/steam.log
```
after completely stopping Steam, then try to start a game, wait for it to fail to the end, close steam. Post `~/steam.log` in a gist or whatever is most convenient, link it here.

An additional step, if you're willing, is to modify the proton file you're using (the location varies with your version, common paths are `~/.steam/root/compatibilitytools.d/<Proton name and version>/proton` and `~/.steam/root/steamapps/common/<Proton name and version>/proton`) to define a function:
```py
def print_dir_tree(rootDir):
    list_dirs = os.walk(rootDir)
    for root, dirs, files in list_dirs:
        for d in dirs:
            print(os.path.join(root, d))
        for f in files:
            print(os.path.join(root, f))
```
And then call it after `if __name__ == "main":`
```py
print_dir_tree("/overrides")
```
If you do this before launching the game, it will add to the log the list of things it actually loaded.

Edit: Here's the branch: https://github.com/LuigiPiucco/nixpkgs/tree/pressure-vessel
