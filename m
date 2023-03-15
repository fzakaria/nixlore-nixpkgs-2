From: "rosxz" <rosxz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_realvnc-vnc-viewer_6.22.515_=E2=86=92_7.0.1?=
Date: Wed, 15 Mar 2023 21:49:55 +0000
Message-ID: <220185.c1470891265@nixpkgs.nixlore.dev>
In-Reply-To: <220185@nixpkgs.nixlore.dev>
References: <220185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220185#issuecomment-1470891265
X-GitHub-Login: rosxz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current package in nixpkgs is broken
Source url for the package has been changed.

The following overlay works:
```nix
let
  version = "7.0.1";
in
{ inputs, ... }: self: super: rec {
  realvnc-vnc-viewer = super.realvnc-vnc-viewer.overrideAttrs (old: {
    version = "7.0.1";
    src = super.fetchurl {
      url = "https://downloads.realvnc.com/download/file/viewer.files/VNC-Viewer-${version}-Linux-x64.rpm";
      sha256 = "26d5745c8fd7dc93219ee150f4f812f66fe75f86db81c1ff15f49ac8e7c9f7ed";
    };
  });
}
```
