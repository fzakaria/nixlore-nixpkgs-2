From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome ISO: limit exceeded
Date: Sat, 08 Jan 2022 22:56:23 +0000
Message-ID: <141521.c1008172004@nixpkgs.nixlore.dev>
In-Reply-To: <141521@nixpkgs.nixlore.dev>
References: <141521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141521#issuecomment-1008172004
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at `nix-build nixos/release.nix -A iso_gnome`, quite a few `dev` outputs sneaked in:

- gnome.mutter → libgtop → glib.dev
- gnome-remote-desktop → libvncserver → zlib.dev
- pipewire-media-session → pipewire.dev
- chrome-gnome-shell → python3.pkgs.brotlicffi → python3.pkgs.brotlicffi.dev
- nix → aws-crt-cpp → s2n-tls.dev
- gnome-photos → ... → python3.pkgs.pygobject3.dev
- flatpak → p11-kit.dev

```ShellSession
$ du result/
2105304	result/
$ du -h result/
2.1G	result/
```
