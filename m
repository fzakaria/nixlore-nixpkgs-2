From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] Fix broken CMake-generated pkg-config files
Date: Mon, 09 May 2022 11:41:46 +0000
Message-ID: <172150.c1120990513@nixpkgs.nixlore.dev>
In-Reply-To: <172150@nixpkgs.nixlore.dev>
References: <172150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172150#issuecomment-1120990513
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> dependency tree of some desktop environment or widget toolkit

Yes, `gtk4` is in the list because of gstreamer:

```
% nix why-depends nixpkgs.gtk4 nixpkgs.gst_all_1.gst-plugins-bad
/nix/store/699xjlyv5n4k4qcwhgxiv0vhv4m5y2kx-gtk4-4.4.1
╚═══lib/gtk-4.0/4.0.0/media/libmedia-gstreamer.so: …gins-base-1.18.4/lib:/nix/store/m3jdcmxgn44v5xz9qikj3hjkcda58awf-gst-plugins-bad-1.18.2/lib:/nix…
    => /nix/store/m3jdcmxgn44v5xz9qikj3hjkcda58awf-gst-plugins-bad-1.18.2
```
