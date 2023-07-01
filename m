From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sat, 01 Jul 2023 01:21:24 +0000
Message-ID: <177578.c1615334367@nixpkgs.nixlore.dev>
In-Reply-To: <177578@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#issuecomment-1615334367
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As long as godot 3 is maintained it can stay
>
> Changing the pname is uneccecary, the name would be `godot3-3.5`, vs just `godot-3.5`
>
> Changing the binary name from upstream is weird. You shouldn't be running these side by side, so name collisions shouldn't matter.
>
> Generally binary names don't have much at all to do with the attribute they're in, and it's quite common for nixpkgs packages to be named `<attribute>_<version>` though there's no real rules about this.
>
> ```
> godot = godot3;
> godot3 = callPackage ...
> godot4 = callPackage ...
> ```
>
> vs
>
> ```
> godot = godot_3;
> godot_3 = callPackage ...
> godot_4 = callPackage ...
> ```
>
> is not important as long as they're consistent

Actually, a Godot developer may very well need to run Godot 3 and Godot 4 side-by-side.  Godot 4 is pretty much a complete rewrite.  Godot 3 is going to remain supported for the foreseeable future, even backported with features from 4.  And there are many reasons *not* to convert an existing project from 3 to 4.  It seems they should be considered two entirely different tools by the same name.

Also, by the way, the derivation already renames the binaries away from what the upstream build process generates.  It generates an executable called "godot.x11.opt.tools.64" for the parameters that the `godot` derivation uses and "godot_server.x11.opt.64" for the parameters that the `godot-server` and `godot-headless` derivations use.  The derivations rename them to match the `pname`s of the derivations themselves.  So the existing `godot` name is entirely custom as it stands.
