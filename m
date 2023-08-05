From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/default.nix: accept build and host arguments
Date: Sat, 05 Aug 2023 20:57:49 +0000
Message-ID: <246690.r1564014804@nixpkgs.nixlore.dev>
In-Reply-To: <246690@nixpkgs.nixlore.dev>
References: <246690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246690#pullrequestreview-1564014804
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am also thinking that this change is unneeded, we already have a way to configure NixOS builds, it's the modules system.

For example, *currently as things are* (and were), nothing stops the current image building from being used declaratively for building cross-built images more succintly:

 - https://github.com/samueldr/cross-system/blob/e3d1e07d1d73be581aafc2411a98aad141ed96b8/default.nix#L19-L45

> (Note that this is still using `nixpkgs.crossSystem.system` since this is from before the deprecation of it, but the same overall mechanisms can be used with the newer semantics. It's been a while since I had to build a cross-compiled image.)

I think @roberth is right here, though removing `system` as a whole will be a breaking change, which would require some thought to handle a deprecation period first. Otherwise removing that input from `<nixpkgs/nixos/default.nix>` is a good thing imo. Having only `configuration` as an input shows that yes, this is the only way to configure NixOS behaviours.

* * *

Though against @roberth's ideations here, I wouldn't even talk about image generation here, it only serves to make the discussion harder with entirely orthogonal and way more complex and nuanced topics.

Image generation implementation is an entirely unique topic, and then having an approachable UX for that is *another entirely independent* thing (though requires having the proper semantics in image building to make things possible).
