From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dota 2 no longer works on NixOS after nemestice update
Date: Thu, 24 Jun 2021 19:40:42 +0000
Message-ID: <128021.c867903193@nixpkgs.nixlore.dev>
In-Reply-To: <128021@nixpkgs.nixlore.dev>
References: <128021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128021#issuecomment-867903193
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

but even adding a libcairo.so doesn't fix the hang.... My assumption is that some shader is failing to build, so the loading screen which is waiting for it to complete, will not ever see it complete:
```
CEntitySystem::BuildEntityNetworking (parallel build of server) took 104.826 msecs for 1246 out of 1266 classes
Failed to load mutations file! scripts/battlepass/ti2018/mutations.txt
No valid vcs file found for shader generic.vfx
material2.cpp(1262): Error creating shader generic.vfx for material dev/panorama_world_panel_lit_opaque.vmat!
material2.cpp(1262): Error creating shader generic.vfx for material dev/panorama_world_panel_lit_opaque.vmat!
material2.cpp(1262): Error creating shader generic.vfx for material dev/panorama_world_panel_lit_opaque.vmat!
material2.cpp(1262): Error creating shader generic.vfx for material dev/panorama_world_panel_lit_opaque.vmat!
material2.cpp(1262): Error creating shader generic.vfx for material dev/panorama_world_panel_lit_default.vmat!
material2.cpp(1262): Error creating shader generic.vfx for material dev/panorama_world_panel_lit_default.vmat!
material2.cpp(1262): Error creating shader generic.vfx for material dev/panorama_world_panel_lit_default.vmat!
material2.cpp(1262): Error creating shader generic.vfx for material dev/panorama_world_panel_lit_default.vmat!
material2.cpp(1262): Error creating shader generic.vfx for material materials/dev/luminaire.vmat!
material2.cpp(1262): Error creating shader generic.vfx for material materials/dev/luminaire.vmat!
material2.cpp(1262): Error creating shader generic.vfx for material materials/dev/luminaire.vmat!
material2.cpp(1262): Error creating shader generic.vfx for material materials/dev/luminaire.vmat!
Error loading resource file "soundevents/soundevents_test.vsndevts_c" (Error: ERROR_FILEOPEN)
src/common/pipes.cpp (761) : Assertion Failed: bReceivedSomething
src/common/pipes.cpp (761) : Assertion Failed: bReceivedSomething
[STEAM] [S_API WARN] CUserRemoteStorage::GetFileSize( user.vcfg ) file not found
name[ 0 ] changing from 'unnamed' to 'xxx'
src/common/pipes.cpp (761) : Assertion Failed: bReceivedSomething
src/common/pipes.cpp (761) : Assertion Failed: bReceivedSomething
[STEAM] [S_API WARN] CUserRemoteStorage::GetFileSize( user_keys.vcfg ) file not found
CHostStateMgr::QueueNewRequest( Idle (levelload), 1 )
ChangeGameUIState: DOTA_GAME_UI_STATE_INVALID -> DOTA_GAME_UI_STATE_LOADING_SCREEN
Source2Init OK
```
