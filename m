From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome.nautilus: No thumbnails for heic/heif files
Date: Thu, 25 Apr 2024 19:20:01 +0000
Message-ID: <164021.c2078013231@nixpkgs.nixlore.dev>
In-Reply-To: <164021@nixpkgs.nixlore.dev>
References: <164021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164021#issuecomment-2078013231
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, https://github.com/NixOS/nixpkgs/pull/153275 was not a blocker for this issue, only for displaying the files in eog.

```nix
environment.systemPackages = [ pkgs.libheif pkgs.libheif.out ];
environment.pathsToLink = [ "share/thumbnailers" ];
```

should be sufficient since https://github.com/NixOS/nixpkgs/pull/212842 added libheif pixbuf-loader and thumbnailer.
