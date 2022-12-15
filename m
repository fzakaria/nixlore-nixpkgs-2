From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages.nvidia_x11.settings is failing to build
Date: Thu, 15 Dec 2022 12:12:19 +0000
Message-ID: <206213.c1352972321@nixpkgs.nixlore.dev>
In-Reply-To: <206213@nixpkgs.nixlore.dev>
References: <206213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206213#issuecomment-1352972321
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this happens if the Makefile fails on `pkg-config --exists wayland-client`.
The wayland library install target always gets called, but if wayland isn't detected it isn't initialized to an actual file.

However the derivation builds just fine on my end with the exact same buildpath, so I am not entirely sure what is causing this build failure. The wayland library is a transitive dependency through `gtk3`, so it should be present even if it isn't explicitly listed.
