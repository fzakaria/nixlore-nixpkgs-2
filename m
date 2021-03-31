From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtheora: Fix compilation when MACOSX_DEPLOYMENT_TARGET=11
Date: Wed, 31 Mar 2021 17:20:07 +0000
Message-ID: <118132.c811267143@nixpkgs.nixlore.dev>
In-Reply-To: <118132@nixpkgs.nixlore.dev>
References: <118132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118132#issuecomment-811267143
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please fetch the latest nixpkgs-review with an overlay from https://github.com/mic92/nixpkgs-review. The master branch no longer turns on sandbox on darwin which most likely caused your issue.

Thanks, got it working with this in ~/.config/nixpkgs/overlays.nix:
```nix
[
  (self: super: {
    nixpkgs-review = super.nixpkgs-review.overrideAttrs (old: {
      version = "2.6.0.rc1.1";
      buildInputs = [(super.python3.withPackages (ps: [ps.pytest]))];
      src = super.fetchFromGitHub {
        owner = "Mic92";
        repo = "nixpkgs-review";
        rev = "9395205ee46c0db722817ac2bc1b4b293779dd2f";
        sha256 = "17aab9wg8a4g4sd0w6lidzrk7r048i9x11328ia2f3ixyx5aipnk";
      };
    });
  })
]

```

it now seems to be busy recompiling the entire world, though.
