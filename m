From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Wed, 03 Feb 2021 23:01:43 +0000
Message-ID: <100655.c772885958@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-772885958
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested, 64 bit games work, 32 bit do not. Can you try to apply [this](https://github.com/LuigiPiucco/nixpkgs/commit/764d979d0ea33ac47a34ab17134e7a57449fa8a6#diff-eb71ed3d7ca411e2ad9a8390f457a0959489417d26e8140ce7e39d35cc439a01), specifically the change to `pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix`, and add the drivers to `extraLibraries` of the Steam expression? The first change is to merge `/usr/share`, so that ICDs for both architectures will be present.
