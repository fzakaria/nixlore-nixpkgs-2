From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Ultima Underworld: The Stygian Abyss
Date: Thu, 02 Mar 2023 08:57:20 +0000
Message-ID: <219129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219129
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

[From Wikipedia](https://en.wikipedia.org/w/index.php?title=Ultima_Underworld:_The_Stygian_Abyss&oldid=1140169870):

>  Ultima Underworld: The Stygian Abyss is a first-person role-playing video game developed by Blue Sky Productions (later Looking Glass Studios) and published by Origin Systems. Released in March 1992, the game is set in the fantasy world of the Ultima series. It takes place inside the Great Stygian Abyss: a large cave system that contains the remnants of a failed utopian civilization. The player assumes the role of the Avatar—the Ultima series's protagonist—and attempts to find and rescue a baron's kidnapped daughter.

Hopefully this can be installed similarly to [Descent 1 & 2](https://github.com/NixOS/nixpkgs/blob/d70f5cd5c3bef45f7f52698f39e7cc7a89daa7f0/pkgs/games/dxx-rebirth/assets.nix) by using `gogUnpackHook`.

I've attempted to install using both Lutris and playonlinux, but neither of them work out of the box on NixOS 22.11. See [How to install libstdc++.so.6 for DOSBox in Lutris?](https://discourse.nixos.org/t/how-to-install-libstdc-so-6-for-dosbox-in-lutris/25887) and #219126. The only way I've been able to create a runnable version is this:

1. `wine setup_ultima_underworld_1.0_cs_\(28190\).exe`
2. `nix-shell --packages dosbox-staging`
3. `cd ~/.wine/drive_c/GOG\ Games/Ultima\ Underworld`
4. Save this [patch](https://www.gog.com/forum/ultima_series/ultima_underworld_in_linux/page1) as `dosboxULTIMA1_single.conf.patch`:

   ```
   --- dosboxULTIMA1_single.conf.orig	2023-03-02 20:42:12.706179781 +1300
   +++ dosboxULTIMA1_single.conf	2023-03-02 22:20:54.399556136 +1300
   @@ -6,9 +6,9 @@
    [autoexec]
    # Lines in this section will be run at startup.
    @echo off
   -mount C ".."
   +mount C "~/.wine/drive_c/GOG Games/Ultima Underworld"
    #mount C "..\cloud_saves" -t overlay
   -imgmount d "..\game.gog" -t iso -fs iso
   +imgmount d "~/.wine/drive_c/GOG Games/Ultima Underworld/game.gog" -t iso -fs iso 
    d:
    goto launcher
    
   ```
5. Apply the patch with `patch -p0 < dosboxULTIMA1_single.conf.patch`
6. Run the game with `dosbox -conf ~/.wine/drive_c/GOG\ Games/Ultima\ Underworld/dosboxULTIMA1.conf -conf ~/.wine/drive_c/GOG\ Games/Ultima\ Underworld/dosboxULTIMA1_single.conf`

**Metadata**

* homepage URL: https://www.gog.com/en/game/ultima_underworld_1_2
* source URL: N/A
* license: Unfree
* platforms: Any, via DOSBox

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219129
