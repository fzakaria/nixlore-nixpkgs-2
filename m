From: "moben" <moben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sat, 24 Oct 2020 14:43:30 +0000
Message-ID: <100655.c715924914@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-715924914
X-GitHub-Login: moben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progress:

The error above is from running the actual `proton` script. As an test, I replaced it with a bash script, which results in bash failing to find `libtinfo.so.6`. The interesting part here is that the NixOS bash doesn't link against that but the one in soldier does.

So binaries are run from the runtime but the libraries aren't present.

Edit: `/lib64/ld-linux-x86-64.so.2` is the one from the host. I think it's likely that this is due to the "reverse usrmerge", as @smcv suspected, as pressure-vessel mounts `/usr` but the binaries still hardcode `/lib64`. I think it makes sense to see if that can be switched in the NixOS wrapper for steam because it's unlikely that the binaries will change as the runtime is debian-based if I understand correctly.
