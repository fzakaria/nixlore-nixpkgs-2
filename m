From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-backends: fix udev rule generation
Date: Tue, 07 Jun 2022 02:13:42 +0000
Message-ID: <176412.c1148117199@nixpkgs.nixlore.dev>
In-Reply-To: <176412@nixpkgs.nixlore.dev>
References: <176412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176412#issuecomment-1148117199
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm not sure why this even tries to build the package. Trying it manually:
```
nix-shell --option substitute false -p perl532Packages.ImageSane
```
Results in:
```
error: Package ‘sane-backends-1.0.32’ in /nix/store/xcf13y0xznpm23pdxgzylynh79dq893h-nixpkgs/nixpkgs/pkgs/applications/graphics/sane/backends/default.nix:106 is not supported on ‘x86_64-darwin’, refusing to evaluate.
```
I guess it was not related to your change at all. Please disregard the failures.
