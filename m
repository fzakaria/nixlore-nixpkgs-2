From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vita3k: init at 2022-10-09
Date: Tue, 11 Oct 2022 18:23:03 +0000
Message-ID: <195556.c1275100553@nixpkgs.nixlore.dev>
In-Reply-To: <195556@nixpkgs.nixlore.dev>
References: <195556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195556#issuecomment-1275100553
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, vita3k's cmake file is such a mess. it tries to compile all the dependencies and doesn't pick up dependencies which are already installed (boost). I don't understand the cmake file.
For example, why does this occur:
```console
-- Compiling Boost...
CMake Error at external/CMakeLists.txt:16 (message):
  Git submodule external/better-enums not found.  Please run: git submodule
  update --init --recursive
Call Stack (most recent call first):
  external/CMakeLists.txt:22 (check_submodules_present)
```
when every submodule in `external` was downloaded (I checked every single one manually while building with `ls`).
It's like the cmake file fights with nix ;-;
