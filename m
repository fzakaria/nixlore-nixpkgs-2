From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dxvk: fix DLL override setup
Date: Sun, 12 Mar 2023 14:36:24 +0000
Message-ID: <220824.c1465215681@nixpkgs.nixlore.dev>
In-Reply-To: <220824@nixpkgs.nixlore.dev>
References: <220824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220824#issuecomment-1465215681
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Manual test for x86_64-linux
```
~/git/nixpkgs -> DXVK_HUD=1 NIX_PATH=nixpkgs=. WINEPREFIX=$(realpath meow) nix-shell -p wineWowPackages.stable -p dxvk
[nix-shell:~/git/nixpkgs]$ winecfg *close GUI with no changes*
[nix-shell:~/git/nixpkgs]$ wine /path/to/Unigine_Heaven-4.0.exe *install*
[nix-shell:~/git/nixpkgs]$ wine explorer *launch .bat in program files x86, start benchmark, verify no HUD*
[nix-shell:~/git/nixpkgs]$ setup_dxvk.sh install
/nix/store/k9nwgwa6yvkpcm51xl8mf1iy9h8j39ic-dxvk/bin/setup_dxvk.sh: line 45: $1: unbound variable
[nix-shell:~/git/nixpkgs]$ wine explorer *launch .bat in program files x86, start benchmark, verify HUD is there*
```
That last step ("verify HUD is there") is what fails in the commit this branch is based on, and this PR does indeed fix it:
![Screenshot of Unigine Heaven running under wine with the DXVK HUD visible](https://user-images.githubusercontent.com/25263210/224551085-2b151f4d-6198-432b-a126-cfbceb134e48.png)

#### Tangential to this PR
I *really* wish we had a NixOS test for this, though the infra to build a d3d11-triangle.exe-esque thing might be missing.

For anyone willing to take that on, [d3d11-triangle](https://github.com/doitsujin/dxvk/blob/0e0ee61d9b879e3ea066326874b0f7aad6f6f18e/tests/d3d11/test_d3d11_triangle.cpp) is a little demo that used to ship with dxvk (that commit is from 2018!) and I suspect it would be an easy target for the NixOS test runner's OCR.
