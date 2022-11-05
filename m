From: "Myaats" <Myaats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pystray: Add appindicator support
Date: Sat, 05 Nov 2022 23:34:29 +0000
Message-ID: <199761.c1304666074@nixpkgs.nixlore.dev>
In-Reply-To: <199761@nixpkgs.nixlore.dev>
References: <199761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199761#issuecomment-1304666074
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was unable to test `plex-mpv-shim` as it seems to have an unrelated error from something related to shader packs, the same error also happens when building it from master on my machine.
```
2022-11-06 00:33:25,073 [    INFO] conf: Loaded settings from json: /home/mats/.config/plex-mpv-shim/conf.json
2022-11-06 00:33:25,299 [    INFO] player: Using libmpv1 playback backend.
2022-11-06 00:33:25,305 [   ERROR] menu: Could not load profile manager.
Traceback (most recent call last):
  File "/nix/store/8j8f30zr8i8771jlrw5csp7s18rwdfiy-plex-mpv-shim-1.10.3/lib/python3.10/site-packages/plex_mpv_shim/menu.py", line 63, in __init__
    profile_manager = VideoProfileManager(self, playerManager)
  File "/nix/store/8j8f30zr8i8771jlrw5csp7s18rwdfiy-plex-mpv-shim-1.10.3/lib/python3.10/site-packages/plex_mpv_shim/video_profile.py", line 24, in __init__
    self.load_shader_pack()
  File "/nix/store/8j8f30zr8i8771jlrw5csp7s18rwdfiy-plex-mpv-shim-1.10.3/lib/python3.10/site-packages/plex_mpv_shim/video_profile.py", line 36, in load_shader_pack
    raise FileNotFoundError("Could not find default shader pack.")
FileNotFoundError: Could not find default shader pack.
Traceback (most recent call last):
  File "/nix/store/8j8f30zr8i8771jlrw5csp7s18rwdfiy-plex-mpv-shim-1.10.3/bin/.plex-mpv-shim-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/8j8f30zr8i8771jlrw5csp7s18rwdfiy-plex-mpv-shim-1.10.3/lib/python3.10/site-packages/plex_mpv_shim/mpv_shim.py", line 47, in main
    from .player import playerManager
  File "/nix/store/8j8f30zr8i8771jlrw5csp7s18rwdfiy-plex-mpv-shim-1.10.3/lib/python3.10/site-packages/plex_mpv_shim/player.py", line 568, in <module>
    playerManager = PlayerManager()
  File "/nix/store/8j8f30zr8i8771jlrw5csp7s18rwdfiy-plex-mpv-shim-1.10.3/lib/python3.10/site-packages/plex_mpv_shim/player.py", line 235, in __init__
    def handle_end_idle(event):
  File "/nix/store/zr87l99vadmr157sa0vbjvwb5mgkc65c-python3.10-mpv-1.0.1/lib/python3.10/site-packages/mpv.py", line 1606, in register
    types = [MpvEventID.from_str(t) if isinstance(t, str) else t for t in event_types] or MpvEventID.ANY
  File "/nix/store/zr87l99vadmr157sa0vbjvwb5mgkc65c-python3.10-mpv-1.0.1/lib/python3.10/site-packages/mpv.py", line 1606, in <listcomp>
    types = [MpvEventID.from_str(t) if isinstance(t, str) else t for t in event_types] or MpvEventID.ANY
  File "/nix/store/zr87l99vadmr157sa0vbjvwb5mgkc65c-python3.10-mpv-1.0.1/lib/python3.10/site-packages/mpv.py", line 299, in from_str
    return getattr(kls, s.upper().replace('-', '_'))
AttributeError: type object 'MpvEventID' has no attribute 'IDLE'
```
