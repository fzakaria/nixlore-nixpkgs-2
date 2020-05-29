From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pkgconfig broken on staging due to pkg-config changes
Date: Fri, 29 May 2020 18:18:28 +0000
Message-ID: <89170.c636115103@nixpkgs.nixlore.dev>
In-Reply-To: <89170@nixpkgs.nixlore.dev>
References: <89170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89170#issuecomment-636115103
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, it's not `pkg-config` that is broken, but `python3.pkgs.pkgconfig`. This Python package provides an Python interface to `pkg-config`. In our expression it inherits the hooks from `pkg-config`. With the changes made by @Ericson2314 that does not function anymore because certain variables do not get substituted. An easy fix would be to inherit those variables there as well so they can be substituted, but I suppose a more robust fix would be if this Python package would propagate `pkg-config`. Note this may cause it to end up in Python run-time closures.
