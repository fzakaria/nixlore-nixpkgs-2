From: "hcur" <hcur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpd: fix wayland build
Date: Fri, 21 Oct 2022 02:09:48 +0000
Message-ID: <196897.r1150221861@nixpkgs.nixlore.dev>
In-Reply-To: <196897@nixpkgs.nixlore.dev>
References: <196897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196897#pullrequestreview-1150221861
X-GitHub-Login: hcur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see no problems with this PR---my only concern is that this is a temporary fix, and I'm hesitant to add a top-level package only to remove it in however long it takes for warpd's author to release a new tagged version. warpd's author seems to be decently active with the project, so I doubt it will be all that long of a wait. I simply wonder whether or not this may cause confusion or hassle after the new tagged version comes out, and if it is or isn't better to either a) just wait for a tagged version or b) rewrite this a bit so that it doesn't add another top-level package and instead makes use of `buildInputs` in a way more similar to how you already have it, just without the extra override in `default.nix`(being newish to Nix, I'm not sure if/how one could go about it that way, just a thought).

As mentioned, I see nothing wrong with this PR and think it would be fine to merge, but someone higher up than me should probably glance over this and see if they want to add this package when it will just be removed by the next tagged release of warpd.
