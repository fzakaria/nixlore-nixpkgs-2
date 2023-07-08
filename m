From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Sat, 08 Jul 2023 20:43:30 +0000
Message-ID: <241741.c1627485702@nixpkgs.nixlore.dev>
In-Reply-To: <241741@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#issuecomment-1627485702
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But, how precisely it would be made? Something like we do with cmake or meson?

An easy (as in easy to design) way to do this would be to have one hook for each phase, like the ones for `buildRustPackage` and `buildNpmPackage`, so we would have something like `zigBuildHook`, `zigCheckHook`, and `zigInstallHook` which will override the default `make` ones
