From: "jeeger" <jeeger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printer is not recognized when SANE is enabled
Date: Wed, 09 Mar 2022 16:52:19 +0000
Message-ID: <147217.c1063139365@nixpkgs.nixlore.dev>
In-Reply-To: <147217@nixpkgs.nixlore.dev>
References: <147217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147217#issuecomment-1063139365
X-GitHub-Login: jeeger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the `sane-desc` command was never run, and the rules were just copied from the sane source. `sane-desc` requires a search path to find description files. After patching `sane-backends` via 
```nix
      sane-backends = super.sane-backends.overrideAttrs (oldAttrs: rec {
        postInstall = builtins.replaceStrings
          ["./tools/sane-desc -m udev"]
          ["./tools/sane-desc -m udev+hwdb -s doc/descriptions:doc/descriptions-external"]
          oldAttrs.postInstall;
      });
```
rules are indeed generated, and the owner isn't changed.
