From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nut: nut-scanner can't find dynamic libraries at runtime
Date: Thu, 02 Jul 2020 21:34:40 +0000
Message-ID: <91730.c653230271@nixpkgs.nixlore.dev>
In-Reply-To: <91730@nixpkgs.nixlore.dev>
References: <91730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91730#issuecomment-653230271
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This probably won't help us here, though - we can't really reuse the output of `pkgconfig` to update the patches.

Can you get their build system to discover things with pkgconfig? Otherwise, probably just hardcoding (and waiting for it to break again) might be fine.

In any case, I'd encourage opening an issue upstream. Not honoring `LD_LIBRARY_PATH`, `RUNPATH` etc. and instead just writing your own logic sounds like a bug to me.
