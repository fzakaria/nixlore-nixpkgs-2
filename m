From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiled git uses wrong bash
Date: Sat, 02 Jan 2021 10:49:20 +0000
Message-ID: <107639.c753458639@nixpkgs.nixlore.dev>
In-Reply-To: <107639@nixpkgs.nixlore.dev>
References: <107639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107639#issuecomment-753458639
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably `pkgs/build-support/setup-hooks/patch-shebangs.sh` using wrong bash:

```
patchShebangsAuto () {
    if [ -z "${dontPatchShebangs-}" -a -e "$prefix" ]; then

        # Dev output will end up being run on the build platform. An
        # example case of this is sdl2-config. Otherwise, we can just
        # use the runtime path (--host).
        if [ "$output" != out ] && [ "$output" = "$outputDev" ]; then
            patchShebangs --build "$prefix"
        else
            patchShebangs --host "$prefix"
        fi
    fi
}
```
