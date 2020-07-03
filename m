From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arpack fails to build with exit code 2
Date: Fri, 03 Jul 2020 09:52:46 +0000
Message-ID: <89215.c653459841@nixpkgs.nixlore.dev>
In-Reply-To: <89215@nixpkgs.nixlore.dev>
References: <89215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89215#issuecomment-653459841
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I was able to work around this issue by creating a `~/.config/nixpkgs/overlays/arpack.nix` to disable the checks in arpack:

```
self: super:

{
  arpack = super.arpack.overrideAttrs(oldAttrs: rec {
    doCheck = false;
  });
}
```

I was able to build octave successfully with that.  I had to hack around a runtime issue finding libamd.2.dylib, will log that as a  separate issue.
