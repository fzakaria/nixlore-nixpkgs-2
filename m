From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: fix for #138376
Date: Thu, 23 Sep 2021 23:39:34 +0000
Message-ID: <138462.c926240756@nixpkgs.nixlore.dev>
In-Reply-To: <138462@nixpkgs.nixlore.dev>
References: <138462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138462#issuecomment-926240756
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's of any help `dmd` started failing after this change:

commit b79483d2b72c8e349a8fa8a6e67e8061d82d6027
Author: Noah Fontes <noah@noahfontes.com>
Date:   Sun Sep 12 15:07:15 2021 -0700

    autoPatchelfHook: fix detection under crossSystem

    In #84415, autoPatchelfHook was taught to use the correct path to the
    readelf binary when a crossSystem is specified. Unfortunately, the
    remainder of the functionality in the script depended on ldd, which only
    reads ELF files of its own architecture. It has the further unfortunate
    quality of not reporting any useful error, but rather that the file is
    not a dynamic executable.

    This change uses patchelf to directly analyze the DT_NEEDED tags in the
    target files instead, which correctly works across architectures. It
    also updates the use of objdump to be prefix-aware $OBJDUMP (which would
    have been required in the PR mentioned above, but we never made it that
    far into the script execution).

 pkgs/build-support/setup-hooks/auto-patchelf.sh | 95 ++++++++++++++++++-------
 1 file changed, 71 insertions(+), 24 deletions(-)
