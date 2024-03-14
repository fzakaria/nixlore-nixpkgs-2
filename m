From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamtinkerlaunch: doesn't do anything
Date: Thu, 14 Mar 2024 15:02:44 +0000
Message-ID: <210018.c1997666743@nixpkgs.nixlore.dev>
In-Reply-To: <210018@nixpkgs.nixlore.dev>
References: <210018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210018#issuecomment-1997666743
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tagging @sonic2kk as I'm at my wits end here.

(You can ignore the discussion in between, it's mostly a duplicate of https://github.com/NixOS/nixpkgs/issues/295902. Important facts are in the main post and that it works for @jakehamilton but not for me.)

Repro:

```
ln -sfn /run/current-system/sw/bin/steamtinkerlaunch ~/.steam/steam/compatibilitytools.d/SteamTinkerLaunch/steamtinkerlaunch
rm -r ~/.config/steamtinkerlaunch/ /dev/shm/steamtinkerlaunch/
```

Then start steam, select STL as the compat tool for a game (I used Just act Natural as it's small and F2P) and launch.

Then observe: Nothing. No window, no actual error message; nothing.

Steam logs show a bunch of `ERROR: ld.so: object '/Volumes/Games/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.` and `pid 1847965 != 1847800, skipping destruction (fork without exec?)` but that's just noise.

Logfile doesn't show any obvious errors to my eye:

```
Thu Mar 14 15:56:33 CET 2024 INFO - setflatpak - started SteamTinkerLaunch from /nix/store/2zm995ah0qa55pydjn7ai3bcgci19aia-steamtinkerlaunch-12.12/bin/.steamtinkerlaunch-wrapped
Thu Mar 14 15:56:33 CET 2024 INFO - initAID - Set AID from STEAM_COMPAT_APP_ID to '1485080'
Thu Mar 14 15:56:33 CET 2024 INFO - initAID - Set OSCDP to STEAM_COMPAT_DATA_PATH '/Volumes/Games/Steam/steamapps/compatdata/1485080'
Thu Mar 14 15:56:33 CET 2024 INFO - loadLanguage - First load the default language 'english' to make sure all variables are filled
Thu Mar 14 15:56:33 CET 2024 INFO - loadLangFile - Language from command line is 'english'
Thu Mar 14 15:56:33 CET 2024 INFO - loadLangFile - SYSTEMSTLCFGDIR is '/nix/store/2zm995ah0qa55pydjn7ai3bcgci19aia-steamtinkerlaunch-12.12/share/steamtinkerlaunch'
Thu Mar 14 15:56:33 CET 2024 INFO - loadLangFile - Command line language 'english' is no file - trying to find its absolute path
Thu Mar 14 15:56:33 CET 2024 INFO - loadLangFile - Loading found system wide /nix/store/2zm995ah0qa55pydjn7ai3bcgci19aia-steamtinkerlaunch-12.12/share/steamtinkerlaunch/lang//english.txt
Thu Mar 14 15:56:33 CET 2024 WARN - updateEditor - 'xdg-open' selected as editor or configured editor not found - trying to find an installed editor installed
Thu Mar 14 15:56:34 CET 2024 INFO - updateEditor - No valid editor found - will fall back to 'xdg-open'.
Thu Mar 14 15:56:34 CET 2024 INFO - loadLanguage - Loading STLLANG from '/Users/atemu/.config/steamtinkerlaunch/global.conf'
Thu Mar 14 15:56:34 CET 2024 INFO - loadLanguage - STLLANG from '/Users/atemu/.config/steamtinkerlaunch/global.conf' is 'english'
Thu Mar 14 15:56:35 CET 2024 INFO - setLocalInstall - Looks like we don't have a local non-root install
Thu Mar 14 15:56:35 CET 2024 INFO - updateConfigEntry - Option 'GLOBALCOLLECTIONDIR' is updated with the new value '/nix/store/2zm995ah0qa55pydjn7ai3bcgci19aia-steamtinkerlaunch-12.12/share/steamtinkerlaunch/collections' in config 'global.conf'
Thu Mar 14 15:56:35 CET 2024 INFO - getCurrentCommandline - No Proton in command line arguments 'waitforexitandrun /Volumes/Games/Just Act Natural/JustActNatural.exe'
Thu Mar 14 15:56:35 CET 2024 INFO - saveOrgVars - Storing some original variables to restore them later
Thu Mar 14 03:56:35 PM CET 2024 INFO - emptyVars - Emptied some original variables as they slowdown several system calls when started from steam
Thu Mar 14 03:56:35 PM CET 2024 INFO - emptyVars - Set $PATH to '/nix/store/4vzal97iq3dmrgycj8r0gflrh51p8w1s-bash-5.2p26/bin:/nix/store/sgpv5hm93gzkcm4s536nmkpag3q5d22s-gawk-5.2.2/bin:/nix/store/fmx804pc0bs1966xq5bb67kark2mww9r-git-2.43.2/bin:/nix/store/320v66ili0mwnyrxj3dwbxm0z8ndkbw7-gnugrep-3.11/bin:/nix/store/k4kwrfs8b5hqys2c2cl9hb7sjswgni94-xxd-vim-9.1.0075/bin:/nix/store/zd0lbbpbh0yapf4ilc7hzdvx87gl746r-unzip-6.0/bin:/nix/store/qn68gcsd7i5ck0vgfggj6bqfaaarjv0z-wget-1.21.4/bin:/nix/store/4p88p0yr14kspc21pcf0lf353vn842sc-xdotool-3.20211022.1/bin:/nix/store/ws69vs7mf68ym7k691l8kj8b9sbfh0fc-xprop-1.2.7/bin:/nix/store/kydr1p8ipa3020ns4x26bvcpff6a582p-xrandr-1.5.2/bin:/nix/store/rvp5wg10bc81nrz0j0l2x5p8bm4sw1f7-xwininfo-1.1.6/bin:/nix/store/00klgpb5vvsvgdvcymayffr13m68v73b-yad-13.0/bin:/run/wrappers/bin:/usr/bin:/usr/sbin:/Users/atemu/.local/bin/:/Users/atemu/.local/bin/:/run/wrappers/bin:/Users/atemu/.nix-profile/bin:/nix/profile/bin:/Users/atemu/.local/state/nix/profile/bin:/etc/profiles/per-user/atemu/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:'
Thu Mar 14 03:56:35 PM CET 2024 START - ######### Initializing Game Launch 1485080 using SteamTinkerLaunch v12.12 #########
Thu Mar 14 03:56:35 PM CET 2024 INFO - main - Starting with a clean log
Thu Mar 14 03:56:35 PM CET 2024 INFO - main - Start creating default configs
Thu Mar 14 03:56:35 PM CET 2024 INFO - createDefaultCfgs - START
Thu Mar 14 03:56:35 PM CET 2024 INFO - loadLanguage - First load the default language 'english' to make sure all variables are filled
Thu Mar 14 03:56:35 PM CET 2024 INFO - loadLangFile - Language from command line is 'english'
Thu Mar 14 03:56:35 PM CET 2024 INFO - loadLangFile - GLOBALSTLLANGDIR is '/nix/store/2zm995ah0qa55pydjn7ai3bcgci19aia-steamtinkerlaunch-12.12/share/steamtinkerlaunch/lang'
Thu Mar 14 03:56:35 PM CET 2024 INFO - loadLangFile - Command line language 'english' is no file - trying to find its absolute path
Thu Mar 14 03:56:35 PM CET 2024 INFO - loadLangFile - Loading found system wide /nix/store/2zm995ah0qa55pydjn7ai3bcgci19aia-steamtinkerlaunch-12.12/share/steamtinkerlaunch/lang/english.txt
Thu Mar 14 03:56:35 PM CET 2024 WARN - updateEditor - 'xdg-open' selected as editor or configured editor not found - trying to find an installed editor installed
Thu Mar 14 03:56:35 PM CET 2024 INFO - updateEditor - No valid editor found - will fall back to 'xdg-open'.
Thu Mar 14 03:56:35 PM CET 2024 INFO - loadLanguage - Loading STLLANG from '/Users/atemu/.config/steamtinkerlaunch/global.conf'
Thu Mar 14 03:56:35 PM CET 2024 INFO - loadLanguage - STLLANG from '/Users/atemu/.config/steamtinkerlaunch/global.conf' is 'english'
Thu Mar 14 03:56:35 PM CET 2024 INFO - createDefaultCfgs - setSteamPaths:
Thu Mar 14 03:56:35 PM CET 2024 INFO - setSteamPaths - Reading Steam Path variables from '/dev/shm/steamtinkerlaunch/steampaths.txt'
Thu Mar 14 03:56:35 PM CET 2024 WARN - updateEditor - 'xdg-open' selected as editor or configured editor not found - trying to find an installed editor installed
Thu Mar 14 03:56:35 PM CET 2024 INFO - updateEditor - No valid editor found - will fall back to 'xdg-open'.
Thu Mar 14 03:56:36 PM CET 2024 INFO - getGameOS - Starting game OS detection
Thu Mar 14 03:56:36 PM CET 2024 WARN - getGameOS - Could not extract the full game binary path from the incoming game launch command, so assuming this is a Windows game!
Thu Mar 14 03:56:36 PM CET 2024 INFO - setWin - '' determined to be a Windows Game
Thu Mar 14 03:56:36 PM CET 2024 INFO - createDefaultCfgs - createProtonList:
Thu Mar 14 03:56:36 PM CET 2024 INFO - createDefaultCfgs - createProtonList end
Thu Mar 14 03:56:36 PM CET 2024 INFO - listAllSettingsEntries - '/dev/shm/steamtinkerlaunch/setentries.txt' already exists - nothing to do
Thu Mar 14 03:56:36 PM CET 2024 INFO - createDefaultCfgs - STOP
Thu Mar 14 03:56:36 PM CET 2024 SKIP - listSteamLibraries - not recreating already available '/dev/shm/steamtinkerlaunch/SteamLibraries.txt'
Thu Mar 14 03:56:36 PM CET 2024 INFO - setSteamLibraryPaths - STEAM_COMPAT_LIBRARY_PATHS set to '/Volumes/Games/Steam/steamapps'
Thu Mar 14 03:56:36 PM CET 2024 INFO - setSteamLibraryPaths - STEAM_COMPAT_MOUNTS set to ''
Thu Mar 14 03:56:36 PM CET 2024 INFO - setSteamLibraryPaths - STEAM_COMPAT_TOOL_PATHS set to ''
Thu Mar 14 03:56:36 PM CET 2024 INFO - main - Checking internal dependencies:
Thu Mar 14 03:56:36 PM CET 2024 INFO - setAwkBin - Found 'gawk' as an 'awk' variant. It should work without any issues, because 'gawk' was tested completely
Thu Mar 14 03:56:36 PM CET 2024 INFO - checkIntDeps - Result of version check for yad binary '/nix/store/00klgpb5vvsvgdvcymayffr13m68v73b-yad-13.0/bin/yad' is '13.0'
Thu Mar 14 03:56:36 PM CET 2024 INFO - main - Initializing first Proton:
Thu Mar 14 03:56:36 PM CET 2024 INFO - initOldProtonArr - Creating an initial array with available Proton versions using the file '/dev/shm/steamtinkerlaunch/ProtonCSV.txt' which was created during a previous run
Thu Mar 14 03:56:36 PM CET 2024 INFO - initFirstProton - Initializing Proton
Thu Mar 14 03:56:36 PM CET 2024 INFO - initFirstProton - No Proton version available in template yet - searching for one
Thu Mar 14 03:56:36 PM CET 2024 INFO - initFirstProton - Updated 'USEPROTON' in '/Users/atemu/.config/steamtinkerlaunch/default_template.conf' to ''
Thu Mar 14 03:56:36 PM CET 2024 INFO - initFirstProton - Initial Proton version 'FIRSTUSEPROTON' from '/Users/atemu/.config/steamtinkerlaunch/default_template.conf' is ''
Thu Mar 14 03:56:36 PM CET 2024 INFO - main - Initializing default window resolution
Thu Mar 14 03:56:36 PM CET 2024 INFO - setInitWinXY - Using '2580x1080' from config '/dev/shm/steamtinkerlaunch/defres.txt'
Thu Mar 14 03:56:36 PM CET 2024 INFO - main - Welcome to SteamTinkerLaunch
Thu Mar 14 03:56:36 PM CET 2024 INFO - removeEmptyFiles - Removing empty files from '/Users/atemu/.config/steamtinkerlaunch/games/appinfo'
Thu Mar 14 03:56:36 PM CET 2024 INFO - removeEmptyFiles - Removing empty files from '/Users/atemu/.config/steamtinkerlaunch/games/header'
Thu Mar 14 03:56:36 PM CET 2024 INFO - main - Checking command line: incoming arguments 'waitforexitandrun /Volumes/Games/Just Act Natural/JustActNatural.exe'
```
