From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphin-emu-beta: fix darwin build
Date: Fri, 09 Sep 2022 12:38:14 +0000
Message-ID: <190373.c1241926621@nixpkgs.nixlore.dev>
In-Reply-To: <190373@nixpkgs.nixlore.dev>
References: <190373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190373#issuecomment-1241926621
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608 I've added a patch that should fix this based on a thread from wireshark (https://seclists.org/wireshark/2021/Aug/7). Looks like `CheckFunctionExists` is needed for `check_function_exists`, which is included in the [`CMakeLists.txt.original`](https://github.com/dolphin-emu/dolphin/blob/c9896e1c4b95b8d8164e505037f3e887d9caf2fb/Externals/minizip/CMakeLists.txt.original#L76) file but not in the `CMakeLists.txt` that's actually used. 

If this turns out to fix the problem I'll open a PR upstream, other `External`s do include `CheckFunctionExists` so this seems like an oversight.

Kind of annoying that I cannot reproduce this, I wonder what could be causing the impurity here. Only thing I could think of is Apple SDK frameworks, but those really should not influence CMake like this. Anyways, could you retry running `nixpkgs-review`?
