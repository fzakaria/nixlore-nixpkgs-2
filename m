From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottles: 2022.1.14-trento-4 -> 2022.2.14-trento
Date: Sun, 30 Jan 2022 17:03:37 +0000
Message-ID: <155130.c1025185663@nixpkgs.nixlore.dev>
In-Reply-To: <155130@nixpkgs.nixlore.dev>
References: <155130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155130#issuecomment-1025185663
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to create an empty gaming bottle:

1) Moved `~/.local/share/bottles`
2) Created a new gaming bottle names "Epic Game Store"

UI:
```
Generating bottle configuration
The WINE config is being updated…
WINE config updated!
Setting Windows version…
Apply CMD default settings…
Optimizing environment…
Applying environment: Gaming…
Installing DXVK…
Installing dependency: Microsoft d3dx9 DLLs from DirectX 9 redistributable…
There was an error creating the bottle.
```
Console:
```
(18:06:59) INFO Installing dxvk for bottle: [EpicGameStore].
/home/asbachb/.local/share/bottles/dxvk/dxvk-1.9.4/setup_dxvk.sh: line 75: /home/asbachb/.local/share/bottles/runners/lutris-ge-7.1-1/bin/wine: No such file or directory
wine: Not a wine executable. Check your $wine.
(18:06:59) INFO Installing dependency [d3dx9] in bottle [EpicGameStore].
/home/asbachb/.local/share/bottles/temp/directx_Jun2010_redist/Apr2005_d3dx9_25_x86.cab: WARNING; possible 5960 extra bytes at end of file.
(18:01:00) ERROR Error while running async job: <bound method Manager.create_bottle of <bottles.backend.manager.Manager object at 0x7f982c273d60>>
Exception: [Errno 2] No such file or directory: '/home/asbachb/.local/share/bottles/temp/win32/d3dx9_25.dll'
  File "/nix/store/bqiyp83maijdr34hv6mcsvx06d23w05p-bottles-2021.12.28-treviso/share/bottles/bottles/utils.py", line 335, in __target
    result = self.task_func(*args, **kwargs)
  File "/nix/store/bqiyp83maijdr34hv6mcsvx06d23w05p-bottles-2021.12.28-treviso/share/bottles/bottles/backend/manager.py", line 1143, in create_bottle
    self.dependency_manager.install(config, [dep, _dep])
  File "/nix/store/bqiyp83maijdr34hv6mcsvx06d23w05p-bottles-2021.12.28-treviso/share/bottles/bottles/backend/dependency.py", line 164, in install
    res = self.__perform_steps(config, step)
  File "/nix/store/bqiyp83maijdr34hv6mcsvx06d23w05p-bottles-2021.12.28-treviso/share/bottles/bottles/backend/dependency.py", line 257, in __perform_steps
    if not self.__step_get_from_cab(config=config, step=step):
  File "/nix/store/bqiyp83maijdr34hv6mcsvx06d23w05p-bottles-2021.12.28-treviso/share/bottles/bottles/backend/dependency.py", line 522, in __step_get_from_cab
    shutil.copy(
  File "/nix/store/i6vabb4div9iy6lsl642d86k1q8riasn-python3-3.9.9/lib/python3.9/shutil.py", line 427, in copy
    copyfile(src, dst, follow_symlinks=follow_symlinks)
  File "/nix/store/i6vabb4div9iy6lsl642d86k1q8riasn-python3-3.9.9/lib/python3.9/shutil.py", line 266, in copyfile
    with open(dst, 'wb') as fdst:
```
