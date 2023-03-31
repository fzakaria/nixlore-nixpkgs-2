From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Ultima Underworld: The Stygian Abyss
Date: Fri, 31 Mar 2023 07:36:25 +0000
Message-ID: <219129.c1491448759@nixpkgs.nixlore.dev>
In-Reply-To: <219129@nixpkgs.nixlore.dev>
References: <219129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219129#issuecomment-1491448759
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already had the extra Lutris packages; they weren't helping.

`innoextract` + `dosbox -conf ./__support/app/dosboxULTIMA1.conf -conf ./__support/app/dosboxULTIMA1_single.conf` did work though. The main reason I wanted a package was to be able to really easily install it, as Nix is an excellent way to install games to run reliably. By packaging in nixpkgs we could also add community patches like [Ultima Hacks](https://github.com/JohnGlassmyer/UltimaHacks) in a way that would allow owners of this game to get the best possible experience with a single command.

For example, to get UU running with Ultima Hacks and the [MIDI patch]([url](http://reconstruction.voyd.net/zips/Uwgm.zip)), I had to do something like this:

1. Download the GOG files
2. `innoextract` the installer
3. Mount the extracted `game.gog` file as a loop device
4. Copy the mounted directory somewhere read-writeable
5. [Patch](https://johnglassmyer.github.io/UltimaHacks/patcher-site/) the `uu.exe` file
6. Download the resulting file
7. Replace the original `uu.exe` file
8. Download the MIDI patch
9. Extract the MIDI patch files into the sound directory
10. Re-package the updated directory as an ISO-9660 file
11. Replace the `game.gog` file with the new ISO.
12. Go to the `UU1/__support` directory (yes, really)
13. Run `dosbox -conf app/dosboxULTIMA1.conf -conf app/dosboxULTIMA1_single.conf`

`nix-shell -p ultima-underworld` followed by `ultima-underworld &` seems preferable. :grin: Hopefully something like this would be possible by some relatively simple mechanism like specifying a GOG API key in a Nix configuration file. This sort of easy install of games potentially from a whole host of game providers could be a bit of a superpower of nixpkgs, IMO.
