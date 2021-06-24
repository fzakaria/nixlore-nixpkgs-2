From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: 0.0.45 -> 0.0.52
Date: Thu, 24 Jun 2021 03:20:03 +0000
Message-ID: <127863.c867303850@nixpkgs.nixlore.dev>
In-Reply-To: <127863@nixpkgs.nixlore.dev>
References: <127863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127863#issuecomment-867303850
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres I looked into this a little more and for `hid`'s check phase to pass, `${hidapi}/lib` needs to be in the `LD_LIBRARY_PATH`. else python can't find the libraries to load.

I'm not 100% sure how the right way to get it there is, and probably persist it to runtime (maybe @jonringer knows the way? maybe patching `__init__.py` with the full path is the most `nix` way?)

The patch version:

```nix
  postPatch = lib.optionalString stdenv.isLinux ''
    hidapi=${hidapi}/lib/libhidapi
    test -d $libusb || { echo "ERROR: $hidapi doesn't exist, please update/fix this build expression."; exit 1; }
    sed -i -e "s|libhidapi|$hidapi|" hid/__init__.py
  '';
```

Inspired by nixpkgs's [`python-modules/hidapi`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/hidapi/default.nix#L28)
