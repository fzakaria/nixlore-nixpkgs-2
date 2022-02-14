From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Current GNOME ISO exceeds Hydra output limit on Hydra
Date: Mon, 14 Feb 2022 21:17:46 +0000
Message-ID: <159612.c1039570415@nixpkgs.nixlore.dev>
In-Reply-To: <159612@nixpkgs.nixlore.dev>
References: <159612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159612#issuecomment-1039570415
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are some suspicious `-dev` output dependencies in the GNOME ISO closure, found [with `nix-tree`](https://github.com/NixOS/nixpkgs/issues/141521#issuecomment-1039535209):

* stdenv-linux → gcc-wrapper-10.3.0 → gcc-10.3.0 → glibc-2.33-108-dev
  * Maybe this one’s [intentional](https://github.com/NixOS/nixpkgs/blob/878d83e3cf7ccfa51f0ca3908a9f2c611de8cbf0/nixos/modules/profiles/installation-device.nix#L98).
* exiv2-0.27.5 → gcc-10.3.0 → glibc-2.33-108-dev
  * I found this to be a result of [`-D_GLIBCXX_ASSERTIONS`](https://github.com/Exiv2/exiv2/blob/v0.27.5/cmake/compilerFlags.cmake#L44). See also #131868.
* gst-editing-services-1.20.0 → gst-devtools-1.20.0
* packagekit-1.2.5pre → nix-2.6.0-dev
* net-snmp-5.9.1-lib → openssl-1.1.1m-dev
* pipewire-media-session-0.4.1 → pipewire-0.3.45-dev
* python3.9-brotlicffi-1.0.9.2 → python3.9-cffi-1.15.0-dev
