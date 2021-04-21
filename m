From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Wed, 21 Apr 2021 23:11:57 +0000
Message-ID: <116365.c824422802@nixpkgs.nixlore.dev>
In-Reply-To: <116365@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#issuecomment-824422802
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I investigated the aarch64 problem a bit more. `Singular/omalloc/configure.ac` calls `AX_PROG_CC_FOR_BUILD`, a cross-compilation macro which seems to be causing the aarch64 failures (even though ofBorg does not cross-compile). I believe we are hitting the same bug as https://github.com/alsa-project/alsa-firmware/issues/3. https://github.com/collares/nixpkgs/commit/d1485a6a996c43b98181f193b6ab4fce967ccf6c reverts to using version 9 of `ax_prog_cc_for_build.m4`, and hopefully this will make ofBorg happy (I still believe the other aarch64 patch is useful, though).

Tagging @flokli in case he knows of a better solution, and @peti since he's very involved with autoconf-archive and might want to be aware of this issue :) [This](https://github.com/Singular/Singular/blob/spielwiese/omalloc/configure.ac) is the failing `configure.ac`. Also, [this](https://github.com/Singular/Singular/blob/spielwiese/libpolys/configure.ac) other `configure.ac` is such that `./configure` runs fine but linking fails when running `make` with the newest `AX_PROG_CXX_FOR_BUILD` but not with the older one. There seems to be some sort of problem with restoring the linker flags. There's more detail in the alsa-firmware issue.
