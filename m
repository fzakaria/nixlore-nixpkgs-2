From: "Zaechus" <Zaechus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rbdoom-3-bfg: Crash on startup with GOG version
Date: Tue, 09 Apr 2024 23:28:57 +0000
Message-ID: <236005.c2046195449@nixpkgs.nixlore.dev>
In-Reply-To: <236005@nixpkgs.nixlore.dev>
References: <236005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236005#issuecomment-2046195449
X-GitHub-Login: Zaechus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The renderprogs2 folder and other files don't come with the GOG or Steam versions. RBDOOM-3-BFG has a more involved installation than other source ports in that its releases provide additional files that need to be extracted over your Doom 3: BFG Edition installation from GOG or Steam. This looks roughly like:
1. Download the two files for the GOG offline installer.
2. Extract the game files either by running the exe with `wine` or `innoextract -gm`.
3. Create a new folder for Doom at one of its default search paths: `~/.local/share/rbdoom3bfg`.
4. Move the `base` directory from the extracted GOG directory into the rbdoom3bfg directory from the last step.
5. Now, download the 7z archive from the latest release of [RBDOOM-3-BFG](https://github.com/RobertBeckebans/RBDOOM-3-BFG/releases) and move the 7z file into the rbdoom3bfg directory. Your `~/.local/share/rbdoom3bfg` directory should contain something like:
```
base
RBDOOM-3-BFG-1.5.1.2-lite-win64-20230523-git-39ae120.7z
```
6. Extract the 7z archive while in the rbdoom3bfg directory using `7z x`. This will add the missing renderprogs2 folder into `base`.
7. Now you can run `RBDoom3BFG` from anywhere.

Additionally, there is a ~6 GB package you can get from ModDB, but it's not required to launch Doom.

You can find this information on the [RBDOOM-3-BFG releases page](https://github.com/RobertBeckebans/RBDOOM-3-BFG/releases).
