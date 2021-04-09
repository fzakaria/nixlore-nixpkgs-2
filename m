From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmlint: darwin.support
Date: Fri, 09 Apr 2021 14:58:04 +0000
Message-ID: <118461.c816743698@nixpkgs.nixlore.dev>
In-Reply-To: <118461@nixpkgs.nixlore.dev>
References: <118461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118461#issuecomment-816743698
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After finding an example of someone else fiddling with scons/ldflags/rpath (https://github.com/taktoa/nix-packages/blob/f972ff5b5510de53d92a6fc985130170387d3a1f/packages/ariamaestosa/default.nix) I tried a similar approach, which builds on NixOS and macOS. (I don't really know if this is OK; we may want to fish around for someone who understands the issues here better?)

Since we've already found one tweak needed to the envs, I decided to just set them instead of patching them in. Here's my current prePatch:

```nix
prePatch = ''
    export CFLAGS="$NIX_CFLAGS_COMPILE" LDFLAGS="''${NIX_LDFLAGS//-rpath /-Wl,-rpath=}"

    # remove source of nondeterminism
    substituteInPlace lib/cmdline.c \
      --replace "__DATE__" "\"Jan  1 1970\"" \
      --replace "__TIME__" "\"00:00:00\""
    substituteInPlace docs/SConscript \
      --replace "gzip -c " "gzip -cn "
  '';
```
