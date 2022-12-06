From: "colin-arnott-xero" <colin-arnott-xero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: confusing reference to podman-mac-helper
Date: Tue, 06 Dec 2022 22:57:21 +0000
Message-ID: <204874.c1340123592@nixpkgs.nixlore.dev>
In-Reply-To: <204874@nixpkgs.nixlore.dev>
References: <204874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204874#issuecomment-1340123592
X-GitHub-Login: colin-arnott-xero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No. Carrying patches has been discussed previously by the podman maintainers. See [#163015 (comment)](https://github.com/NixOS/nixpkgs/pull/163015#issuecomment-1100962295), most of it applies here.

I concede your point, and am not pushing back, but this one feels like it is in a different class.

> IIRC it still hardcodes `/usr/local` in places.

yep, it does; see below.
 
> Yes, it's the path to the unwrapped binary.

sure, but even I am unclear exactly how to get it into PATH; non-technical users are going to be lost.

> Yeah guess that would work but fixing it upstream somehow would be better.

what would be your proposed upstream fix? I cannot see a clean way for a tool like podman to keep around a launchctl plist that auto-retargets the correct binary in the `/nix/store`. This seems like binaries containing systemd service definitions.

> How would it make things worse? I think we should probably add `podman-mac-helper` to the output and let a user choose whether to use a nix-darwin module (which I think is better but may not fit everyones workflow) or the builtin helper?

`podman-mac-helper` does [some interesting things](https://github.com/containers/podman/blob/e4e7e41ce5f87987e70d4ef85c598bcc8fcb07f6/cmd/podman-mac-helper/install.go#L194) during the install, and I think it fundamentally violates expectations about nix and the store. We certainly include other things (say `pacman`) in the nixpkgs do this too, but I would wager users expect them to do that, where here the fact that podman is pinned to a terrifying old version will cause debugging hell?
