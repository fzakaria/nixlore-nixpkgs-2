From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox (all versions): some WebExtensions and first boot landing page crash silently
Date: Fri, 08 Apr 2022 21:48:46 +0000
Message-ID: <167785.c1093389289@nixpkgs.nixlore.dev>
In-Reply-To: <167785@nixpkgs.nixlore.dev>
References: <167785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167785#issuecomment-1093389289
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I configured my system with

```nix
{
  system.replaceRuntimeDependencies = [{
    original = pkgs.glibc;
    replacement = pkgs.glibc.overrideAttrs (old: {
      patches = old.patches ++ [
        (pkgs.fetchpatch {
          url = "https://patchwork.sourceware.org/project/glibc/patch/20220314175316.3239120-2-sam@gentoo.org/raw/";
          hash = "sha256-YNqBMiNQW78cPu740P01iefAM4EQU9YwRAAmfh9Mfp0=";
        })
      ];
    });
  }];
}
```

and wrapped all packages in my user environment with a similar application of `replaceDependency`. (It would probably have been sufficient to wrap only Firefox, but I wanted to do a complete test.)

I get one console warning from Firefox:

`(/nix/store/50g6xfhppripm74h198kbmnapgs6f31a-firefox-bin-99.0/usr/lib/firefox-bin-99.0/firefox-bin:321213): GLib-WARNING **: 14:38:39.981: getpwuid_r(): failed due to: Permission denied.`

but it’s working fine.
