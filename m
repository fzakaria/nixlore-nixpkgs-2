From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: confusing reference to podman-mac-helper
Date: Tue, 06 Dec 2022 22:41:53 +0000
Message-ID: <204874.c1340110145@nixpkgs.nixlore.dev>
In-Reply-To: <204874@nixpkgs.nixlore.dev>
References: <204874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204874#issuecomment-1340110145
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  should we try and patch

No. Carrying patches has been discussed previously by the podman maintainers. See https://github.com/NixOS/nixpkgs/pull/163015#issuecomment-1100962295, most of it applies here.

> we could also try and include podman-mac-helper

https://github.com/NixOS/nixpkgs/blob/6c319982430f0dd934b42e9759cf4c8a45ff6f2d/pkgs/applications/virtualization/podman/default.nix#L51-L53

IIRC it still hardcodes `/usr/local` in places.

> but it seems like it would make things worse

Yes, it's the path to the unwrapped binary.

> and the right solution is a nix-darwin module?

Yeah guess that would work but fixing it upstream somehow would be better.
