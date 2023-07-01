From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sat, 01 Jul 2023 00:58:04 +0000
Message-ID: <177578.c1615318634@nixpkgs.nixlore.dev>
In-Reply-To: <177578@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#issuecomment-1615318634
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As long as godot 3 is maintained it can stay

Changing the pname is uneccecary, the name would be `godot3-3.5`, vs just `godot-3.5`

Changing the binary name from upstream is weird. You shouldn't be running these side by side, so name collisions shouldn't matter.

Generally binary names don't have much at all to do with the attribute they're in, and it's quite common for nixpkgs packages to be named `<attribute>_<version>` though there's no real rules about this.
```
godot = godot3;
godot3 = callPackage ...
godot4 = callPackage ...
```
vs
```
godot = godot_3;
godot_3 = callPackage ...
godot_4 = callPackage ...
```
is not important as long as they're consistent
