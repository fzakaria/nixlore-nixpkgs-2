From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashlink: init at 1.11
Date: Thu, 24 Jun 2021 14:44:44 +0000
Message-ID: <116321.c867694649@nixpkgs.nixlore.dev>
In-Reply-To: <116321@nixpkgs.nixlore.dev>
References: <116321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116321#issuecomment-867694649
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to package Hashlink a while ago but gave up when I found out that their Makefile and their CMakeLists build *different sets of libraries*, and neither builds all of the packages the other builds. For example, the CMakeLists files don't build `ssl.hdll`, but the Makefile doesn't build `sqlite.hdll`.

These libraries are built by both cmake and make:
- fmt.hdll
- sdl.hdll
- ui.hdll
- uv.hdll

These libraries are built by make, but not cmake:
- mysql.hdll
- openal.hdll
- ssl.hdll
- mesa.hdll (with `MESA=1` in `makeFlags`, although the build seems to be broken)

These libraries are built by cmake, but not make:
- sqlite.hdll
