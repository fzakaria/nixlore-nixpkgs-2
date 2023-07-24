From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: The future of SDKs on Darwin
Date: Mon, 24 Jul 2023 01:02:18 +0000
Message-ID: <242666.c1647044280@nixpkgs.nixlore.dev>
In-Reply-To: <242666@nixpkgs.nixlore.dev>
References: <242666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242666#issuecomment-1647044280
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode

> Would it be possible to mix packages from different platforms under that scheme?

It should be, the same way we can currently build container images on darwin by using a linux package set. Not sure if that pattern fits the use cases you have in mind but at least it's possible, and we can add helper functions around it to make it more ergonomic.

> What would that look like in a derivation? Something like this?

Yeah, something like that. I'm not sure about the specifics, it looks like they're the wrong way around, but maybe if we add `darwinVersion` in addition to `darwinMinVersion` it would be clearer. This brings up an interesting question, what version of the sdk should be provided at runtime if the two don't match? The min version / version distinction only really makes sense for macOS without nix, since the package and the runtime sdk are decoupled.
