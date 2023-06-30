From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: 2.10.4 -> 2.10.18
Date: Fri, 30 Jun 2023 09:29:26 +0000
Message-ID: <223134.c1614391546@nixpkgs.nixlore.dev>
In-Reply-To: <223134@nixpkgs.nixlore.dev>
References: <223134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223134#issuecomment-1614391546
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hello @mayjs, is it possible to update to 2.11.11 since the encryption method is updated and newer and older version are no longer compatible. Notes created in a newer version cannot be decrypted in the older version.
> 
> Yes, updating should be easy, usually a version bump and update of the checksums in the package is enough. Judging by this PR it might take a while for the update to get merged though, so you might need to use an overlay in the meantime.

Ah, i am trying, but still pretty new to NixOS so i made this, and it is downloading and installing, but in the app the version remains 2.10.18

```nix
`nixpkgs.overlays = [ 
    (final: prev: {
      joplin-desktop = prev.joplin-desktop.overrideAttrs ( oldAttrs: {
        version = "2.11.11";
        name = "joplin-desktop-2.11.11";
        src = prev.fetchurl {
          url = "https://github.com/laurent22/joplin/releases/download/v2.11.11/Joplin-2.11.11.AppImage";
          sha256 = "afae3ecbe2df32b26751d69b55d6a4e7e2d0079d182ceb8c5dfb65678b370bfc";
          };         
        });
      }
    )
  ];
```
