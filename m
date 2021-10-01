From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] friture: 0.47 -> 0.48, add myself as maintainer
Date: Fri, 01 Oct 2021 01:18:48 +0000
Message-ID: <140036.rc719874784@nixpkgs.nixlore.dev>
In-Reply-To: <140036.rc719506507@nixpkgs.nixlore.dev>
References: <140036@nixpkgs.nixlore.dev> <140036.rc719506507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140036#discussion_r719874784
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/friture/unlock_constraints.patch b/pkgs/applications/audio/friture/unlock_constraints.patch
> @@ -1,34 +1,30 @@
> [...]
> -+    "pyrr>=0.10.3",
> ++    "sounddevice<=0.4.2",
> ++    "rtmixer<=0.1.3",
> ++    "docutils<=0.17.1",
> ++    "numpy>=1.21.1",
> ++    "PyQt5<=5.15.4",
> ++    "appdirs<=1.4.4",
> ++    "pyrr<=0.10.3",

To expand a bit more on this.
nixpkgs has a function called `substituteInPlace` in stdenv which is a function to replace a string in a file.
if you grep into nixpkgs you should find many uses of it.
When I first saw this, I had a question why do we use a custom function rather than sed for example. Basically that function has additional checks and warnings. For example it will fail if you try to apply it on a binary file. It will warn you if the pattern you are trying to match, doesn't actually match.
Feel free to ask questions if anything isn't clear.
