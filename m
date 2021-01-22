From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Fri, 22 Jan 2021 21:46:43 +0000
Message-ID: <100655.c765703098@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-765703098
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested this, and it wasn't using `RPATH` at all, due to the behavior of patchelf when `RUNPATH` already exists. I had to remove `RUNPATH` first, and now it is using `RPATH`. However, now I face the versioning issue, which apparently was never gone. So, for testing only, I will bundle the newer glib. I don't even know how it worked before, but I guess I just didn't clean my runtime properly.

I won't jinx it by saying it's working, by I'd like you to try updating steam-runtime-tools once you have a moment. Sorry to bother you so much...

It's running the game properly on my machine, but I've learned that's not a good indicator. Also, my process is:

1. Open Steam, go to the game Steam Linux Runtime - Soldier, open the properties dialog and browse for `Verify integrity of game files`. Clicking that should reset any modifications done prior.
2. Apply the _v2-entry-point patch from SteamLinuxRuntime.
3. Build steam-runtime-tools.
4. Copy the result into the runtime's pressure-vessel folder.
5. Try and run the game though Steam. Usually, if it fails, I use this command to get a very verbose log and save it to ~/steam.log:

    ```sh
        CAPSULE_DEBUG=all PRESSURE_VESSEL_VERBOSE=1 steam 2>&1 | tee ~/steam.log
    ```
