From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Mon, 04 Mar 2024 21:16:36 +0000
Message-ID: <248547.c1977470678@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1977470678
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij sorry if this is obvious, but I want to understand this better. Is the goal basically for LD_FALLBACK_PATH to be a post-DT_RUNPATH injection? E.g. the lookup sequence being:

- $LD_PRELOAD
- DT_RPATH *if DT_RPATH exists*
- $LD_LIBRARY_PATH
- DT_RUNPATH *if DT_RPATH not set*
- $LD_FALLBACK_PATH
- `/etc/ld.so.cache`
- `/lib`, `/usr/lib`

Is it right to say:
- If DT_RPATH is not set, then patching a directory into the back of DT_RUNPATH gets the fallback-job done
   - (edit: But isnt always possible because some binaries are signed, and using patchelf would break the signature)
- If DT_RPATH is set, then putting a directory at the back of LD_LIBRARY_PATH gets the fallback-job done
    - But, that isn't always possible because some binaries overwrite LD_LIBRARY_PATH instead of prepending to LD_LIBRARY_PATH.
       - Are the binaries overwriting their own runtime-copy of LD_LIBRARY_PATH, and that affects the dynamic lookup? I didn't realize shared object lookup was *that* dynamic.
