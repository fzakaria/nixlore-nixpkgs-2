From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sat, 22 Oct 2022 20:09:13 +0000
Message-ID: <177578.rc1002571226@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc1002525484@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc1002525484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r1002571226
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -1,108 +1,136 @@
> [...]
> +  sconsFlags = [
> +    "platform=${self.buildPlatform}"
> +    "tools=${lib.boolToString self.shouldBuildTools}"
> +    "target=${self.buildTarget}"
> +    "bits=64"
> +    "touch=true"
> +    "pulseaudio=true"
> +    "udev=true"

Based on the detect.py file you linked, all three are enabled by default, and specifying them here may be redundant...

The main reason I have these here is because:
1) In the case of `touch`, it used to enable it if `libXi != null`, which didn't make any sense as Sandro pointed out, because this should never be null.  Thus this simplifies `true`.
2) In the case of `pulseaudio`, it used to be simply set to `false`.  I think audio didn't work for me when it was like this, so I changed it to true.  (Or maybe I'm misremembering, and audio worked fine without it, but I saw no *reason* for it to be false, because it built and ran fine either way.)  Maybe there are circumstances where it shouldn't be enabled, but I'm not sure what those are or how to detect them here.
3) In the case of `udev`, it used to be that they had a `withUdev` attribute in the input attrset, and it had a default value of `true`.  Nowhere in nixpkgs was this ever overridden to be false.  So I simplified it to just be `true`, with the expectation that if someone wants to override it, they can do so with overrideAttrs instead.

It's not particularly convenient to override `sconsFlags` via `overrideAttrs`, because it's just a list of strings that happen to contain key-value pairs, so you can't easily change the value of one of the flags.  I used to have it represented as an attrset that's _converted_ into a list of strings, but Sandro indicated this was too complicated so I simplified it to what it is now.  Should be able to replace the `true`s with `${self.someFlag}` though.
