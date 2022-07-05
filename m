From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprpaper: init at unstable-2022-07-04
Date: Tue, 05 Jul 2022 08:35:29 +0000
Message-ID: <180192.c1174778525@nixpkgs.nixlore.dev>
In-Reply-To: <180192@nixpkgs.nixlore.dev>
References: <180192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180192#issuecomment-1174778525
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Minor, but when running, the app prints out where it was built from: https://github.com/hyprwm/hyprpaper/blob/ae2c232afcbac705a1621c38be499ea302b0628f/src/main.cpp#L6 The current build process does not pass those variables in: https://github.com/hyprwm/hyprpaper/blob/fdaea3d78af54b18c70e04f691bb035d02e5ab6f/CMakeLists.txt#L21
> 
> Would be nice to get `rev` in there.

One way to make this work is to add `leaveDotGit = true` to `fetchFromGitHub` but I think then it requires `nativeBuildInputs = [ gitMinimal ]` to make the build system know about the Git status. (maybe `gitMinimal` is enough for the build system ?)

Another way is to patch `CMakeLists.txt` to set these variables staticlly.

What do you prefer ?
