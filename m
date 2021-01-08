From: "expelledboy" <expelledboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: Linking issue in qrupdate, used by octave, on darwin
Date: Fri, 08 Jan 2021 11:34:42 +0000
Message-ID: <107747.c756709099@nixpkgs.nixlore.dev>
In-Reply-To: <107747@nixpkgs.nixlore.dev>
References: <107747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107747#issuecomment-756709099
X-GitHub-Login: expelledboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~/.config/nixpkgs/overlays/octave.nix

```nix
self: super:
let
  inherit (super) lib;
in
{
  octave = super.octave.overrideAttrs (o: {
    buildInputs = (lib.remove self.darwin.apple_sdk.frameworks.Accelerate o.buildInputs);
  });
}
```

Okay I cant actually tell if this was applied, but it re-build everything so I am assuming. The problem still persists. Do I not need to change the lib path during build?
